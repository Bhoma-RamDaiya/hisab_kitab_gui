importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js');
const firebaseConfig = {
  apiKey: "AIzaSyD9tWg3IRrHluBXNtd01tGF7TNLCDYP1MA",
  authDomain: "hisab-kitab-application.firebaseapp.com",
  projectId: "hisab-kitab-application",
  storageBucket: "hisab-kitab-application.firebasestorage.app",
  messagingSenderId: "692093602181",
  appId: "1:692093602181:web:114d9ac6ce54eba0b6dcec"
};
firebase.initializeApp(firebaseConfig);

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('Background message received:', payload);
  const notificationTitle = payload.notification?.title || 'New notification';
  const notificationOptions = {
    body: payload.notification?.body,
    icon: '/icons/Icon-192.png',
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});