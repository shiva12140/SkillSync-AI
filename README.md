# ✨ SkillSync-AI — AI Resume Screening & Tailoring Platform

**SkillSync-AI** is a full-stack AI career assistant built with **FastAPI** and **React 19 (Vite)**. Upload a PDF resume and job description to run multi-dimension ATS screening, identify skill gaps, tailor your CV, and generate matching cover letters.

---

## ✨ Features

- **ATS Resume Screening (`POST /api/analyze`):** Detailed match breakdown across technical skills, experience, education, and domain alignment.
- **Resume Tailoring (`POST /api/tailor`):** Rewrites bullet points and summary sections to align cleanly with target job descriptions.
- **Cover Letter Generator (`POST /api/cover-letter`):** Generates targeted, role-specific cover letters directly from your CV and JD.
- **Combined Suite (`POST /api/premium`):** Generates both tailored resume and cover letter in one workflow.
- **Export Support:** Export generated resumes and cover letters to PDF or DOCX right from the UI.

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | React 19, Vite, Tailwind CSS, Framer Motion, Three.js |
| **Backend** | FastAPI, Pydantic, Uvicorn, Gunicorn, PyPDF2 |
| **AI Inference** | NVIDIA NIM API (`google/gemma-2-2b-it` via OpenAI SDK) |
| **Deployment** | Vercel (`frontend`) + Render (`backend/render.yaml`) |

---

## 🚀 Local Setup

### 1. Clone the Repository
```bash
git clone https://github.com/shiva12140/SkillSync-AI.git
cd SkillSync-AI
```

### 2. Configure Backend
```bash
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
# Add your NVIDIA_API_KEY inside .env
uvicorn main:app --reload --port 8000
```

### 3. Configure Frontend
```bash
cd frontend
npm install
npm run dev
```
*(Optional: set `VITE_API_URL=http://localhost:8000` in `frontend/.env` for local backend testing, or use `./host_locally.sh`.)*

---

## 📄 License

MIT License — see [LICENSE](LICENSE).

---

*Built by **Shiva** ([shiva12140](https://github.com/shiva12140)).*
