/**
 * Billet 22 - Configuration Firebase. Console Firebase > Parametres du projet >
 * Vos applications > Web (</>) : coller ici les valeurs affichees.
 */
export const firebaseConfig = {
  apiKey: "AIzaSyDdva5uPeWLsflwaJCjLBtJEwV8tq0eukk",
  authDomain: "exam-final-1517d.firebaseapp.com",
  projectId: "exam-final-1517d",
  storageBucket: "exam-final-1517d.firebasestorage.app",
  messagingSenderId: "170857910811",
  appId: "1:170857910811:web:eb20c66550de8b2fe11ebe"
};


/** Faux tant que la configuration est vide : l'application reste alors 100 % locale. */
export function isFirebaseConfigured(): boolean {
  return firebaseConfig.apiKey !== "";
}
