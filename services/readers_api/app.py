from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

@app.route('/api/readers')
def readers():
    return jsonify({'service': 'readers-api', 'status': 'ok'}), 200

@app.route('/api/readers-api/health')
def readers_api_health():
    return jsonify({'status': 'healthy'}), 200
