from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

@app.route('/api/staff')
def staff():
    return jsonify({'service': 'staff-api', 'status': 'ok'}), 200

@app.route('/api/staff-api/health')
def staff_api_health():
    return jsonify({'status': 'healthy'}), 200
