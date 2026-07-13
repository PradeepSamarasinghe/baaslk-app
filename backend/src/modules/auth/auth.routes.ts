import { Router } from 'express';
import { sendOtp, verifyOtp } from './auth.controller';

const router = Router();

router.post('/send-otp', sendOtp as any);
router.post('/verify-otp', verifyOtp as any);

export default router;
