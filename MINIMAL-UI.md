# Hylki minimal UI (unofficial personal modification)

Based on Hylki 2.3.2 development source, upstream commit `5d29492b792015926a38a8b67822f30f01b9575e`.
Upstream: https://github.com/hyprlab/hylki (AGPL-3.0-or-later). Original license and attribution retained.

- Sender avatars in the message list and the account chip above the subject are off by default. Existing saved preferences are respected.
- Reader sender and attached-message avatars are visually hidden; their unused indent is removed.
- The recipient count badge becomes an unfilled chevron, with recipient details and the original button text accessible.
- No mail transport, account, security or storage logic is changed.

On an existing profile, disable Settings > Message List > Show sender avatars and Settings > Reading > Show account in message header if previously enabled.

The GitHub Actions build produces an unofficial Debian 13 amd64 artifact with a separate Debian package revision (+minimal1). It keeps the upstream application ID and paths. Back up your profile before upgrading. A later official package can replace this custom build. No release or signing is performed by CI.
