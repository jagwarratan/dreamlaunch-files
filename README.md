# 🌾 MandiMitra

> **Know the Market. Sell Smarter.** 🚜📊

MandiMitra is a **farmer-focused market decision-support platform** designed to help farmers make more informed selling decisions. It helps users discover nearby mandis, compare crop prices across markets, estimate transportation costs, and understand their **estimated net return** before selling their produce.

---

## 🎯 About the Project

MandiMitra was developed as an **SIH (Smart India Hackathon) prototype** with a focus on making market information easier to understand and use.

Instead of looking at a single market price, MandiMitra brings together key factors such as:

- 🏪 Nearby mandi discovery
- 💰 Crop price comparison
- 🚚 Transportation cost estimation
- 📈 Price trend visualization
- 🧮 Estimated net return calculation

> ⚠️ **Prototype Notice:** MandiMitra currently uses **simulated/demo market data** for the prototype. It is **not connected to live mandi data**.

---

## 🚀 Key Features

### 🏪 Mandi Discovery
Discover nearby markets and explore available mandi information.

### 💰 Multi-Mandi Price Comparison
Compare crop prices across different mandis to understand where the estimated return may be better.

### 🚚 Transport Cost Estimation
Estimate transportation expenses associated with taking produce to a selected market.

### 🧮 Estimated Net Return
Go beyond the listed market price by considering estimated transportation costs to calculate an estimated net return.

### 📊 Price Trend Visualization
Visualize crop price trends to make market information easier to understand.

---

## 🧠 Product Idea

MandiMitra focuses on a simple idea:

> **A market price alone does not tell the whole story.**

By combining market prices with estimated transportation costs, the platform aims to help farmers understand the potential return from different selling locations.

---

## 🛠️ Technology Stack

| Layer | Technology |
|---|---|
| 🎨 Frontend | Flutter + Dart |
| 📱 Platforms | Web + Mobile Responsive |
| ⚙️ Backend | Python + FastAPI |
| 📦 Data | JSON-based simulated/demo data |
| 🌐 Frontend Hosting | Firebase Hosting *(planned)* |
| ☁️ Backend Hosting | Python-compatible hosting *(planned)* |

---

## 📁 Project Structure

```text
MandiMitra/
├── frontend/          # Flutter application (Web + Mobile)
├── backend/           # Python FastAPI backend
├── docs/              # Project documentation
└── README.md          # Project documentation
```

---

## ⚡ Getting Started

### 1️⃣ Clone the Repository

```bash
git clone <your-repository-url>
cd MandiMitra
```

### 2️⃣ Frontend — Flutter Web

```bash
cd frontend
flutter pub get
flutter run -d chrome
```

### 3️⃣ Backend — FastAPI

Open another terminal and run:

```bash
cd backend
python -m venv .venv
```

#### Windows

```bash
.venv\Scripts\activate
```

Then install the dependencies:

```bash
pip install -r requirements.txt
```

Start the FastAPI server:

```bash
uvicorn app.main:app --reload --port 8000
```

### ❤️ Backend Health Check

Once the backend is running:

```text
http://localhost:8000/api/health
```

---

## 📌 Current Development Status

### 🏗️ Phase 0 — Project Foundation

- [x] Flutter project initialized
- [x] Web support enabled
- [x] FastAPI backend initialized
- [x] `/api/health` endpoint active

### 🔜 Planned Development

- [ ] Phase 1 — Design System + Landing Page
- [ ] Phase 2 — Farmer Dashboard
- [ ] Phase 3 — Market Explorer & Mandi Details
- [ ] Phase 4 — Mandi Comparison
- [ ] Phase 5 — Price Analytics & Transport Calculator
- [ ] Phase 6 — Saved Markets, Alerts & AI Assistant
- [ ] Phase 7 — API Integration & Final Polish

---

## 🗺️ Roadmap

```text
Project Foundation
        ↓
Design System & Landing Page
        ↓
Farmer Dashboard
        ↓
Market Explorer
        ↓
Mandi Comparison
        ↓
Price Analytics
        ↓
Transport Calculator
        ↓
Saved Markets & Alerts
        ↓
AI Assistant
        ↓
API Integration & Final Polish
```

---

## 🎯 SIH Prototype Purpose

MandiMitra was built for the **Smart India Hackathon (SIH)** to demonstrate the following core capabilities:

- 📍 Mandi-wise crop price discovery
- 🔄 Multi-mandi price comparison
- 🚛 Transportation cost estimation
- 💵 Estimated net return calculation
- 📈 Price trend visualization

---

## 🔮 Future Scope

The prototype roadmap includes:

- 🌐 Integration with real market/mandi APIs
- 🔔 Market alerts and notifications
- ⭐ Saved/favourite markets
- 🤖 AI-powered assistance
- 📊 More detailed market analytics
- ✨ Final UI/UX polish

> These are planned capabilities and are not represented as currently implemented features.

---

## 💡 Key Product Message

> **MandiMitra helps farmers move from simply knowing the market price to understanding where their produce may provide a better estimated return.** 🌾

---

## ⚠️ Prototype Disclaimer

This repository represents an **SIH prototype**. The current version uses **simulated/demo market data** and should not be treated as a source of live market prices or real-time mandi information.

---

## 👨‍💻 Project

**MandiMitra — SIH Prototype**

Built with ❤️ using **Flutter, Dart, Python & FastAPI**.

