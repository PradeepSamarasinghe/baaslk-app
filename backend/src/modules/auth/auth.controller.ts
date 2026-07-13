import { Request, Response } from 'express';
import jwt from 'jsonwebtoken';
import pool from '../../config/db';

const JWT_SECRET = process.env.JWT_SECRET || 'fallback_secret_key';

export const sendOtp = async (req: Request, res: Response) => {
  try {
    const { phone } = req.body;
    if (!phone) {
      return res.status(400).json({ error: 'Phone number is required' });
    }

    // In a real app, integrate with Twilio/SMS gateway here.
    // For MVP, we mock the OTP.
    const mockOtp = '123456';
    
    console.log(`[Mock SMS] Sent OTP ${mockOtp} to ${phone}`);

    res.status(200).json({ message: 'OTP sent successfully', success: true });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const verifyOtp = async (req: Request, res: Response) => {
  try {
    const { phone, otp } = req.body;

    if (!phone || !otp) {
      return res.status(400).json({ error: 'Phone and OTP are required' });
    }

    // Mock validation
    if (otp !== '123456') {
      return res.status(401).json({ error: 'Invalid OTP' });
    }

    // Check if user exists
    let userResult = await pool.query('SELECT * FROM users WHERE phone = $1', [phone]);
    let user = userResult.rows[0];

    if (!user) {
      // Create new user (Role selection comes later)
      const insertResult = await pool.query(
        'INSERT INTO users (phone, full_name, role, status) VALUES ($1, $2, $3, $4) RETURNING *',
        [phone, 'New User', 'pending_role', 'active']
      );
      user = insertResult.rows[0];
    }

    // Issue JWT
    const token = jwt.sign(
      { id: user.id, role: user.role, phone: user.phone },
      JWT_SECRET,
      { expiresIn: '30d' }
    );

    res.status(200).json({
      success: true,
      token,
      user: {
        id: user.id,
        role: user.role,
        phone: user.phone,
        fullName: user.full_name
      }
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
