from flask import Flask

application = Flask(__name__)


@application.get("/")
def home():
    return "<h1>Chokchai Lerdsuwanrut</h1>"


@application.get("/health")
def health():
    return {"status": "ok"}, 200
