
from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def home():
    return "Welcome to MedNeura Backend!"


@app.route("/api/health", methods=["GET"])
def health_check():
    return jsonify({
        "status": "success",
        "message": "MedNeura backend is running!",
        "application": "MedNeura"
    })


if __name__ == "__main__":
    app.run(debug=True)
