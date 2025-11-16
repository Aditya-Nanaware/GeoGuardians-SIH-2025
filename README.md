# 🛰️ **GeoGuardians – Smart Tourist Safety System**

### *Smart India Hackathon 2025 – Software Edition (Proposed Solution)*

**Frontend Developer: Aditya Nanaware**

---

## 🎯 **Problem Statement**

Tourist safety remains a major challenge in high-density travel regions due to:

* Lack of real-time incident reporting
* No unified digital identity verification
* Missing live communication channel between tourists & authorities
* Poor monitoring of safe zones, crowd density & anomalies

**GeoGuardians** solves this by integrating AI-driven anomaly detection, blockchain-based Digital IDs, geo-fencing alerts, and a live authority dashboard.

---

## 🚀 **Our Solution**

A unified, scalable, cross-platform smart safety ecosystem:

### ✔ AI-powered anomaly detection

Detect unusual crowd behaviour, SOS voice triggers, unsafe incidents, and movement anomalies.

### ✔ Blockchain-secured Digital ID (DID)

Tamper-proof tourist identity to reduce fraud & ensure verified users.

### ✔ Geo-fencing alert engine

Automatic alerts when tourist enters/exits unsafe zones, high-risk crowd areas, or restricted locations.

### ✔ Real-time communication module

Tourists can instantly reach authorities (chat, voice SOS, alerts).

### ✔ Centralized command dashboard

Authorities receive live incidents, heatmaps, user routes, and alerts.

---

# 🧩 **System Architecture**

```
Tourist Mobile App (Flutter)
    |-- Geo-fencing Engine
    |-- Incident Reporter
    |-- Travel Buddy AI
    |-- Voice SOS Trigger
    |-- DID Verification Module
         |
         v
Backend Gateway (Node/PHP/Firebase)
    |-- Authentication + DID Validation
    |-- AI Anomaly Detection (Python)
    |-- Live Location Tracking
    |-- Notification Engine
         |
         v
Authority Dashboard (Web App)
    |-- Incident Monitor
    |-- Map Heatmaps
    |-- Tourist Safety Logs
    |-- Respond / Broadcast Alerts
```

---

# 📱 **Tourist App – Frontend (Flutter UI Built)**

*(This is the part actually implemented for SIH Submission)*

### ✔ **Registration & DID Linking**

* Tourist registration
* Government ID linking
* DID verification flow

### ✔ **Live Location & Geo-Alerts**

* Live map tracking
* Nearby safe spots
* Geo-fence detection
* Danger zone alerts

### ✔ **Incident Reporting**

* Report theft, harassment, accidents
* Upload images, videos
* Auto-share location

### ✔ **Voice SOS Assistance**

* “Help Me!” keyword detection
* Instant alert dispatch

### ✔ **Travel Buddy AI**

* Quick travel safety tips
* 24×7 chatbot assistance

### ✔ **Safety Log & Tour Summary**

* Daily movement logs
* Incidents history
* Auto-generated summary

---

# 🖥️ **Authority Dashboard (Planned)**

### Includes:

✔ Real-time incident feed
✔ Map heatmaps (crowd, alerts, SOS)
✔ Tourist safety log access
✔ Broadcast emergency alerts
✔ Route replay visualization

---

# 🛠️ **Tech Stack**

| Module                 | Technology                            |
| ---------------------- | ------------------------------------- |
| **Tourist App**        | Flutter (Dart)                        |
| **Backend Gateway**    | Node.js / PHP / Firebase (planned)    |
| **AI Engine**          | Python + OpenCV + CNN Models          |
| **Maps & Geo-fencing** | Google Maps APIs                      |
| **Blockchain DID**     | Hyperledger Indy / Ethereum-based DID |
| **Dashboard**          | React / Flutter Web (planned)         |

---


# ▶️ **How to Run the Flutter App (Frontend)**

```bash
flutter pub get
flutter run
```

---

# 🧪 **Modules Under Development**

* AI anomaly detection engine
* Blockchain DID registry
* Real-time dashboard backend
* Push notifications
* Cloud storage and analytics

---

# 🏆 **Smart India Hackathon 2025 Submission**

The project was submitted under the theme:
**Tourism & Hospitality – Smart Tourist Safety System**


# 📸 **Screenshots (Flutter Frontend)**

Add screenshots like this:
<div style="display: flex; flex-wrap: wrap; gap: 10px;">
  <img src="https://github.com/user-attachments/assets/0bc8c1bc-dc7f-43bc-8cd2-90d683ed7058" width="260"/>
  <img src="https://github.com/user-attachments/assets/c647366d-a109-4cee-bfce-4106b022f09d" width="260"/>
  <img src="https://github.com/user-attachments/assets/84edbaaf-43ad-48b6-a6cc-738b701f3564" width="260"/>
  <img src="https://github.com/user-attachments/assets/31911386-2af1-422b-a04d-24c025844a99" width="260"/>
  <img src="https://github.com/user-attachments/assets/c70dd768-3400-4c67-b505-4e0255e104cf" width="260"/>

  <img src="https://github.com/user-attachments/assets/515e4f16-a405-4dbb-ac10-7f8a215aa843" width="260"/>
  <img src="https://github.com/user-attachments/assets/a0a8323a-e203-4161-8f75-6b8b8dcbc205" width="260"/>
  <img src="https://github.com/user-attachments/assets/195c5c82-55a5-42f0-be6c-f2920bc4f6ac" width="260"/>
  <img src="https://github.com/user-attachments/assets/89b28556-a697-4caf-a1d7-940bd9a7d942" width="260"/>
  <img src="https://github.com/user-attachments/assets/473e35ab-3a6b-426d-9568-12f4132e81ac" width="260"/>

  <img src="https://github.com/user-attachments/assets/cf72abe7-45d1-4a01-a795-8ebdd43b7894" width="260"/>
  <img src="https://github.com/user-attachments/assets/a8e37806-e6ce-4aaf-bb25-362855bd2eaa" width="260"/>
  <img src="https://github.com/user-attachments/assets/47e66ed6-3fbc-433f-a4be-cdc4775433ff" width="260"/>
  <img src="https://github.com/user-attachments/assets/9e99b02e-3d36-4156-93b0-2aa20aa2326c" width="260"/>
  <img src="https://github.com/user-attachments/assets/acef45ff-4f96-4576-8b3e-40954512f227" width="260"/>

  <img src="https://github.com/user-attachments/assets/8a4e8688-08df-4b37-84d2-16870463542b" width="260"/>
  <img src="https://github.com/user-attachments/assets/c0c35ce3-d0b0-4749-b21b-1b6d2375246c" width="260"/>
  <img src="https://github.com/user-attachments/assets/b6ef34c7-4cc6-4978-aa1b-56f458822405" width="260"/>
  <img src="https://github.com/user-attachments/assets/c22f029c-e26d-49b7-956f-0531731173c0" width="260"/>
  <img src="https://github.com/user-attachments/assets/33cee430-e00a-40d9-81b1-5661b4116928" width="260"/>

  <img src="https://github.com/user-attachments/assets/18291ff9-c579-4fcb-8ebf-06b7a51d6957" width="260"/>
  <img src="https://github.com/user-attachments/assets/ad327cc0-7d07-4cc0-a353-7f9fdab42a9a" width="260"/>
</div>



---

