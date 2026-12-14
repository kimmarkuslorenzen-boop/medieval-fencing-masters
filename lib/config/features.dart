/// Feature switches for the UI. The code behind a hidden feature stays in
/// the app; only entry points (routes, buttons, menu items) are hidden.
library;

/// Account / sign-in UI (Supabase Auth). Hidden for version 1.0: the
/// catalog and training sync work without a login.
const kShowAccount = false;
