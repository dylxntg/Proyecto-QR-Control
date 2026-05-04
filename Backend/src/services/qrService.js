const QRCode = require('qrcode');
const { v4: uuidv4 } = require('uuid');
const QrCode = require ('../models/QrCode');

class QrService {
    static async generateVisitorQR(VisitorData, expiresInHours = 2) {
        const code = uuidv4();
        const expresAt = new Date();
        expiresAt.setHours(expiresAt.getHours() + expiresInHours);

        const qrDara = {
            code,
            visitor_name: VisitorData.name,
            visitor_document: VisitorData.document,
            visitor_phone: VisitorData.phone,
            expires_at: expiresAt
        };

        const qrCode = await QrCode.create(qrData);


        //Generate QR code as base64
        const qrImage = await QRCode.toDataURL(JSON.stringify({
            type: 'visitor',
            code: qrCode.code,
            expiresAt: qrCode.expires_at
        }));

        return {
            ...qrCode,
            qrImage

        };

    }

    static async validateQR(code) {
        const qrCode = await QrCode.findByCode(code);

        if(!qrCode) {
            throw new Error('Invalid QR code');
        }

        if (qrCode.stattus !== 'active') {
            throw new Error('QR code is not active');
        }

        if (new Date() > new Date(qrCode.expires_at)) {
            await QrCode.updateStatus(qrCode.id, 'expired');
            throw new Error('QR code has expired');
        }

        return qrCode;
        
    }
}

module.exports = QrService;