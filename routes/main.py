
from flask import Blueprint, jsonify

main_bp = Blueprint("main", __name__)

@main_bp.route("/api/health", methods=["GET"])
def health_check():
    return jsonify({
        "success": True,
        "project": "MedNeura",
        "message": "MedNeura Backend is working!",
        "status": "Online"
    }), 200
