/// Centralized String constants for Retro-Kawaii messenger app.
abstract final class AppStrings {
  // App & General
  static const String appName = 'MeshLink';
  static const String appTagline = 'RETRO-KAWAII MESH MESSENGER';
  static const String version = 'v1.0.0-p2p';

  // Splash
  static const String splashLoading = 'INITIALIZING_MESH_NODE...';

  // Onboarding Slide 1
  static const String slide1Title = 'OFFLINE MESH CHAT';
  static const String slide1Description =
      'Connect directly with nearby peers over Bluetooth and Wi-Fi Direct without cell towers or internet access.';

  // Onboarding Slide 2
  static const String slide2Title = 'AES-256 ENCRYPTION';
  static const String slide2Description =
      'Your messages are end-to-end encrypted with military-grade AES-256 GCM. Only your intended recipient can decrypt them.';

  // Onboarding Slide 3
  static const String slide3Title = 'ZERO SERVERS';
  static const String slide3Description =
      'No central databases, no corporate tracking, and no cloud servers storing your personal data. Truly peer-to-peer.';

  // Buttons & Controls
  static const String next = 'NEXT ▶';
  static const String skip = 'SKIP ⏩';
  static const String getStarted = 'GET STARTED ✨';
  static const String continueToAuth = 'CONTINUE TO AUTH ▶';

  // Auth Page
  static const String authTitle = 'AUTH_LOGIN.EXE';
  static const String authSubtitle = 'Select your identity to connect to the mesh network';
  static const String loginAsGuest = 'LOGIN AS GUEST 👾';
  static const String loginWithKey = 'CONNECT WITH MESH KEY 🔑';
  static const String authSuccess = 'AUTH SUCCESSFUL!';

  // Home Page
  static const String homeTitle = 'MESH_NODE_ACTIVE 🌐';
  static const String homeWelcome = 'Welcome back to MeshLink!';
  static const String homeConnectedPeers = 'Nearby Peers: 4 Nodes Connected';
  static const String logout = 'DISCONNECT / LOGOUT 🚪';
}
