#!/bin/bash
set -euxo pipefail

dnf install -y python3 python3-pip
mkdir -p /opt/chokchai-webapp
cat > /opt/chokchai-webapp/application.py <<'PY'
from flask import Flask
application = Flask(__name__)
@application.get("/")
def home():
    return "<h1>Chokchai Lerdsuwanrut</h1>"
@application.get("/health")
def health():
    return {"status": "ok"}, 200
PY
python3 -m pip install Flask gunicorn
cat > /etc/systemd/system/chokchai-webapp.service <<'UNIT'
[Unit]
Description=Chokchai Flask web application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/opt/chokchai-webapp
ExecStart=/usr/local/bin/gunicorn --workers 2 --bind 0.0.0.0:80 application:application
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now chokchai-webapp
