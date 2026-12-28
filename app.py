import os

from flask import Flask

app = Flask(__name__)


@app.route("/")
def home():
    version = os.getenv("APP_VERSION", "local")
    return f"Hello from my pipeline! Version: {version}\n"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5002)