const Database = require('../config/database');
const bcrypt = require('bcryptjs');

class User {
    static async create(userData) {
        const { email, password, first_name, last_name, document_type, document_number, role } = userData;
        const hashedPassword = await bcrypt.hash(password, 10);
        
        const query = `
            INSERT INTO users (email, password_hash, first_name, last_name, document_type, document_number, role)
            VALUES ($1, $2, $3, $4, $5, $6, $7)
            RETURNING id, email, first_name, last_name, role
        `;
        
        const result = await Database.query(query, [email, hashedPassword, first_name, last_name, document_type, document_number, role]);
        return result.rows[0];
    }

    static async findByEmail(email) {
        const query = 'SELECT * FROM users WHERE email = $1';
        const result = await Database.query(query, [email]);
        return result.rows[0];
    }

    static async findById(id) {
        const query = 'SELECT id, email, first_name, last_name, role, is_active FROM users WHERE id = $1';
        const result = await Database.query(query, [id]);
        return result.rows[0];
    }

    static async update(id, updates) {
        const fields = [];
        const values = [];
        let paramCount = 1;
        
        for (const [key, value] of Object.entries(updates)) {
            fields.push(`${key} = $${paramCount}`);
            values.push(value);
            paramCount++;
        }
        
        values.push(id);
        const query = `UPDATE users SET ${fields.join(', ')}, updated_at = CURRENT_TIMESTAMP WHERE id = $${paramCount} RETURNING *`;
        const result = await Database.query(query, values);
        return result.rows[0];
    }

    static async delete(id) {
        const query = 'DELETE FROM users WHERE id = $1 RETURNING id';
        const result = await Database.query(query, [id]);
        return result.rows[0];
    }

    static async findAll(filters = {}) {
        let query = 'SELECT id, email, first_name, last_name, role, is_active, created_at FROM users WHERE 1=1';
        const values = [];
        let paramCount = 1;
        
        if (filters.role) {
            query += ` AND role = $${paramCount}`;
            values.push(filters.role);
            paramCount++;
        }
        
        if (filters.is_active !== undefined) {
            query += ` AND is_active = $${paramCount}`;
            values.push(filters.is_active);
            paramCount++;
        }
        
        query += ' ORDER BY created_at DESC';
        const result = await Database.query(query, values);
        return result.rows;
    }
}

module.exports = User;