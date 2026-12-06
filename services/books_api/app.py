from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

@app.route('/api/books')
def books():
    return jsonify({'service': 'books-api', 'status': 'ok'}), 200

@app.route('/api/books-api/health')
def books_api_health():
    return jsonify({'status': 'healthy'}), 200
