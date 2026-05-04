const AccessLog = require('../models/AccessLog');
const QRService = require('../services/qrService');
const User = require('../models/User');

class AccessController {
    static async registerEntry(req, res) {
        try {
            const { qrCode, userId } = req.body;
            
            // Validate QR if present (for visitors)
            let qrData = null;
            if (qrCode) {
                qrData = await QRService.validateQR(qrCode);
            }
            
            const now = new Date();
            const isLate = now.getHours() > 6 || (now.getHours() === 6 && now.getMinutes() > 15);
            
            const accessLog = await AccessLog.create({
                user_id: userId,
                qr_code_id: qrData?.id,
                access_type: 'entry',
                access_time: now,
                is_late: isLate
            });
            
            // Update QR status if visitor
            if (qrData) {
                await AccessLog.updateQRStatus(qrData.id, 'Entry recorded');
            }
            
            res.json({
                success: true,
                accessLog,
                message: isLate ? 'Late entry recorded' : 'Entry recorded successfully'
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ error: error.message });
        }
    }
    
    static async registerExit(req, res) {
        try {
            const { qrCode, userId } = req.body;
            
            let qrData = null;
            if (qrCode) {
                qrData = await QRService.validateQR(qrCode);
            }
            
            const accessLog = await AccessLog.create({
                user_id: userId,
                qr_code_id: qrData?.id,
                access_type: 'exit',
                access_time: new Date()
            });
            
            // Check for alert if visitor exceeds 2 hours
            if (qrData) {
                const entryLog = await AccessLog.findLastEntryByQR(qrData.id);
                if (entryLog) {
                    const duration = (new Date() - new Date(entryLog.access_time)) / (1000 * 60 * 60);
                    if (duration > 2) {
                        // Generate alert
                        await AccessLog.createAlert(qrData.id, 'Visitor exceeded 2 hours');
                    }
                }
            }
            
            res.json({
                success: true,
                accessLog,
                message: 'Exit recorded successfully'
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ error: error.message });
        }
    }
    
    static async getAttendance(req, res) {
        try {
            const { startDate, endDate, status, name, documentId } = req.query;
            
            const filters = {
                startDate,
                endDate,
                status,
                name,
                documentId
            };
            
            const attendance = await AccessLog.getAttendanceReport(filters);
            res.json(attendance);
        } catch (error) {
            console.error(error);
            res.status(500).json({ error: 'Server error' });
        }
    }
}

module.exports = AccessController;