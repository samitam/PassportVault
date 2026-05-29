# 🛂 PassportVault

A production-level iOS application built with SwiftUI that securely stores and manages travel documents like passports and visas. Inspired by Apple Wallet, it includes Face ID authentication, OCR scanning, and CloudKit sync.

---

## 🚀 Features

- 🔐 Face ID / Biometric Authentication
- 🧾 Passport & Visa Storage (Digital Wallet UI)
- 📸 OCR Scanning using VisionKit
- ☁️ CloudKit Sync for backup & restore
- ⏰ Travel & Expiry Reminders (Local Notifications)
- 💾 Secure storage using Keychain
- 🧠 MVVM + Clean Architecture
- 🎨 Apple Wallet-inspired UI
- 🧪 XCTest Unit Testing Support

---

## 🏗 Architecture

This project follows **MVVM + Clean Architecture**

## 🔐 Security

- Face ID authentication using LocalAuthentication
- Sensitive data stored securely in Keychain
- CloudKit private database sync
- No third-party data tracking

---

## 🧪 Testing

- Unit Tests for ViewModels
- Service layer tests
- OCR parsing tests
