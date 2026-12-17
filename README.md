# HAWQ.

A local-first iPhone messenger project targeting iOS 16+.

## Current foundation

- SwiftUI application shell with Chats, Channels, and Settings tabs.
- Local device identity generated on first launch and stored on-device.
- Russian and English interface strings, with system-language default and an in-app language switch.
- System appearance support.
- Initial MultipeerConnectivity service scaffold for future nearby iPhone discovery and transport.

## Important status

This is an initial app foundation, **not a completed messenger**. Real message delivery, group/channel membership, authenticated key exchange, end-to-end encryption, and encrypted Export/Import backups are not implemented yet. Do not use this prototype for private or sensitive communication.

## Build

Open `HAWQ.xcodeproj` in Xcode 15 or newer, select an iOS 16+ simulator or device, then build the `HAWQ` scheme.

The GitHub Actions workflow builds an unsigned app bundle and packages it as an IPA artifact. An unsigned IPA may require signing with your own certificate before installation, depending on the installer and device configuration.

## Architecture direction

- SwiftUI for the interface.
- CryptoKit for a reviewed cryptographic protocol implementation.
- Keychain for device-held private key material.
- MultipeerConnectivity for nearby iPhone discovery and local transport.
- A password-encrypted backup format for Export/Import, including the key material required to restore encrypted conversations.

Cryptography must be designed and tested as a complete protocol before describing messages as end-to-end encrypted.


Builds are triggered automatically by pushes to `main`. The generated IPA is unsigned and must be signed with a valid certificate before installation on a physical iPhone.
