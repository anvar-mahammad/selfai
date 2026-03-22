#!/bin/bash

set -e

PROJECT_DIR=~/Desktop/selfai

echo "==============================="
echo "  SelfAI Project Setup"
echo "==============================="
echo ""

# ─── Install Node.js 20 if not installed ─────────────────
if ! command -v node &> /dev/null; then
    echo "[1/5] Installing Node.js 20..."
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt install -y nodejs
else
    echo "[1/5] Node.js already installed: $(node -v)"
fi

# ─── Install pip dependencies ────────────────────────────
echo "[2/5] Installing Python dependencies..."
pip3 install flask psycopg2-binary

# ─── Create React app ───────────────────────────────────
echo "[3/5] Creating React app..."
cd "$PROJECT_DIR"

if [ -d "frontend" ]; then
    echo "  frontend/ already exists, skipping create-react-app"
else
    npx create-react-app frontend
fi

# ─── Install React dependencies ─────────────────────────
echo "[4/5] Installing React dependencies..."
cd frontend
npm install react-router-dom

# ─── Add proxy + create folders ─────────────────────────
echo "[5/5] Configuring project..."
node -e "
const pkg = require('./package.json');
pkg.proxy = 'http://localhost:5000';
require('fs').writeFileSync('./package.json', JSON.stringify(pkg, null, 2));
"
mkdir -p src/components src/forms src/pages

echo ""
echo "==============================="
echo "  Setup complete!"
echo "==============================="
echo ""
echo "Project structure ready at: $PROJECT_DIR"
echo ""
echo "  selfai/"
echo "  ├── app.py              ← Flask backend (paste manually)"
echo "  └── frontend/"
echo "      └── src/"
echo "          ├── App.js"
echo "          ├── App.css"
echo "          ├── components/"
echo "          │   └── FormField.js"
echo "          ├── forms/"
echo "          │   ├── ClientForm.js"
echo "          │   ├── TechnicianForm.js"
echo "          │   ├── ReservationForm.js"
echo "          │   └── ProblemForm.js"
echo "          └── pages/"
echo "              └── AddRecords.js"
echo ""
echo "Next: paste the source code into each file."
