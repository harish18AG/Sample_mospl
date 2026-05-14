const express = require('express');
const jwt = require('jsonwebtoken');
const Joi = require('joi');
const products = require('../data/products.json');
const categories = require('../data/categories.json');
const { requireAuth, requireRole } = require('../middleware/auth');

const router = express.Router();
const ok = (res, data, meta = {}) => res.json({ data, meta });

router.post('/auth/login', (req, res) => {
  const schema = Joi.object({ email: Joi.string().email().required(), password: Joi.string().min(6).required() });
  const { error, value } = schema.validate(req.body);
  if (error) return res.status(400).json({ error: error.message });
  const role = value.email.includes('admin') ? 'admin' : 'customer';
  const token = jwt.sign({ uid: 'demo-user', email: value.email, role }, process.env.JWT_SECRET || 'dev-secret-change-me', { expiresIn: '12h' });
  return ok(res, { token, role });
});

router.post('/auth/otp', (req, res) => ok(res, { verificationId: 'demo-verification', expiresInSeconds: 120 }));
router.post('/auth/google', (req, res) => ok(res, { token: 'firebase-google-session-placeholder' }));
router.post('/auth/2fa/verify', (req, res) => ok(res, { verified: true }));

router.get('/products', (req, res) => {
  const { category, q } = req.query;
  const filtered = products.filter((product) => {
    const byCategory = category ? product.category === category : true;
    const byQuery = q ? `${product.name} ${product.category} ${product.shortDescription}`.toLowerCase().includes(String(q).toLowerCase()) : true;
    return byCategory && byQuery;
  });
  return ok(res, filtered, { count: filtered.length });
});
router.get('/products/:id', (req, res) => {
  const product = products.find((item) => item.id === req.params.id);
  if (!product) return res.status(404).json({ error: 'Product not found' });
  return ok(res, product);
});
router.get('/categories', (req, res) => ok(res, categories));
router.get('/cart', requireAuth, (req, res) => ok(res, []));
router.post('/cart', requireAuth, (req, res) => ok(res, { ...req.body, userId: req.user.uid }));
router.get('/wishlist', requireAuth, (req, res) => ok(res, []));
router.post('/wishlist', requireAuth, (req, res) => ok(res, { ...req.body, userId: req.user.uid }));
router.post('/orders', requireAuth, (req, res) => ok(res, { id: `ORD-${Date.now()}`, status: 'confirmed', ...req.body }));
router.get('/orders', requireAuth, (req, res) => ok(res, []));
router.get('/tracking/:orderId', requireAuth, (req, res) => ok(res, [
  { status: 'Packed', at: new Date().toISOString() },
  { status: 'Shipped', at: new Date(Date.now() + 86400000).toISOString() },
]));
router.post('/reviews', requireAuth, (req, res) => ok(res, { status: 'pending_moderation', ...req.body }));
router.get('/notifications', requireAuth, (req, res) => ok(res, []));
router.get('/analytics/overview', requireAuth, requireRole('admin'), (req, res) => ok(res, {
  revenue: 1845000,
  orders: 842,
  averageOrderValue: 2191,
  topCategory: 'Leather Bags',
}));
router.get('/admin/dashboard', requireAuth, requireRole('admin'), (req, res) => ok(res, {
  inventoryAlerts: products.filter((p) => p.stock < 25).length,
  pendingReviews: 18,
  deliveryExceptions: 4,
}));
router.get('/ai/recommendations/:userId', (req, res) => ok(res, products.filter((_, index) => index % 9 === 0).slice(0, 12), { model: 'rules-plus-embedding-ready' }));
router.post('/ai/chat', (req, res) => {
  const message = String(req.body.message || '').toLowerCase();
  const reply = message.includes('wallet')
    ? 'For wallets, choose full-grain leather with RFID lining. I recommend Cognac or Matte Black for premium daily use.'
    : 'I can help with product discovery, sizing, delivery, returns, and styling suggestions for MOSPL leather collections.';
  return ok(res, { reply });
});
router.get('/ai/sales-insights', requireAuth, requireRole('admin'), (req, res) => ok(res, {
  forecast: 'Leather Bags and Premium Collections are projected to grow 18% next month.',
  actions: ['Increase Travel Bags stock', 'Promote wallets as checkout add-ons', 'Feature office bags for weekday campaigns'],
}));

module.exports = router;
