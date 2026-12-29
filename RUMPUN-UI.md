# Hylki / Rumpun UI preview

Unofficial visual adaptation of [Hylki](https://github.com/hyprlab/hylki), based on the approved HTML concept. This branch retains Hylki's GTK4/libadwaita widgets, native mail transports, account storage, GNOME Online Accounts, calendar and task integration, and its isolated WebKit mail document renderer. It does not replace those with the HTML mockup.

- Five Rumpun palettes, theme-aware chrome, Onest typography, a rounded opaque workspace, restrained navigation and message selection, larger subject and calmer reader chrome.
- Tags and folder hints are plain text in Rumpun; row tint is off by default and lone mail uses a continuous reading surface. Contacts appears only in the footer.
- Classic sidebar and Compose/search by default; existing custom options remain accessible. The first upgrade adopts Rumpun for a stock palette and moves the untouched default sidebar combination to the classic layout. Other palette choices persist. Select System or any other palette in Settings → Appearance to switch back.
- Existing accounts, messages, credentials and security preferences are not migrated or modified by the new appearance. The upstream avatar/reader-minimal preference changes remain.
- Calendar, Tasks and Contacts use the original native features. The Tasks sidebar action opens Hylki's existing task panel, rather than introducing another data store. Settings remains the native settings window. Existing adaptive toolbar, sidebar resizing, search scope and custom actions are preserved.
- The HTML's single global search bar is represented by Hylki's real pinned search field; no duplicate search engine or fake controls.

Onest is distributed under the SIL Open Font License 1.1 (see resources/rumpun/OFL.txt). Hylki and its derivative code remain under the upstream AGPL-3.0-or-later. Original branding is retained; this is not an official Hyprlab release.

Build with the branch's Debian workflow; its visual smoke uses isolated HYLKI_DEMO and the installed package. No real mail accounts are involved. Physical GNOME Wayland testing is separate.
