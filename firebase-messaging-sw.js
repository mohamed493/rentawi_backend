importScripts("https://www.gstatic.com/firebasejs/3.9.0/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/3.9.0/firebase-messaging.js");

// Initialize the Firebase app in the service worker by passing in the
// messagingSenderId.
firebase.initializeApp({
  apiKey: "AIzaSyBXG0wCiIY2m2vxsvoe8SpeuG8m4FD8z0c",
  authDomain: "test-shab.firebaseapp.com",
  projectId: "test-shab",
  storageBucket: "test-shab.appspot.com",
  messagingSenderId: "212285614761",
  appId: "1:212285614761:web:c51f82507cbb840b95d7b8",
  measurementId: "G-E1HR2YDQ3D",
});

// Retrieve an instance of Firebase Messaging so that it can handle background
// messages.
const messaging = firebase.messaging();
// Get registration token. Initially this makes a network call, once retrieved
// subsequent calls to getToken will return from cache.
// messaging
//     .getToken({
//         vapidKey:
//             "BOf3u2HMBq98nCOo7X5fP0Ieq37-PBFHkJ-XNU1eKZ2yYbm9XvtVBBkCbetiftvuyVaAMG21q_C672pRu5WtNSQ"
//     })
//     .then(currentToken => {
//         if (currentToken) {
//             // Send the token to your server and update the UI if necessary
//             // ...
//             console.log("/////" + currentToken + "////");
//         } else {
//             // Show permission request UI
//             console.log(
//                 "No registration token available. Request permission to generate one."
//             );
//             // ...
//         }
//     })
//     .catch(err => {
//         console.log("An error occurred while retrieving token. ", err);
//         // ...
//     });

messaging.setBackgroundMessageHandler(function (payload) {
  const notificationTitle = payload.data.title;
  const notificationOptions = {
    body: payload.data["body"],
    //icon: payload.notification.icon, // Optional: Add the path to an icon
  };

  return self.registration.showNotification(
    notificationTitle,
    notificationOptions
  );
});
