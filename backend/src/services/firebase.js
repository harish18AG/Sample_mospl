const admin = require('firebase-admin');

function initializeFirebase() {
  if (admin.apps.length) return admin.app();
  if (process.env.FIREBASE_SERVICE_ACCOUNT_JSON) {
    const credential = admin.credential.cert(JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT_JSON));
    return admin.initializeApp({ credential, storageBucket: process.env.FIREBASE_STORAGE_BUCKET });
  }
  return admin.initializeApp({ projectId: process.env.FIREBASE_PROJECT_ID || 'mospl-dev' });
}

module.exports = { admin, initializeFirebase };
