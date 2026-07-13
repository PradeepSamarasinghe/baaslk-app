import express from 'express';
import cors from 'cors';
import authRoutes from './modules/auth/auth.routes';
import cors from 'cors';

const app = express();

app.use(cors());
app.use(express.json());

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

// Routes
app.use('/api/auth', authRoutes);

export default app;
