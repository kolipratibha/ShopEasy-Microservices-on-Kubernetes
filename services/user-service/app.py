from flask import Flask, jsonify, request

app = Flask(__name__)

users = []

@app.route('/health')
def health():
    return jsonify({"status": "healthy"}), 200

@app.route('/users')           # ← Ye add karo!
def get_users():
    return jsonify({"users": users}), 200

@app.route('/users/register', methods=['POST'])
def register():
    return jsonify({"message": "User registered!"}), 201

@app.route('/users/login', methods=['POST'])
def login():
    return jsonify({"message": "Login successful!"}), 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)

# from flask import Flask, jsonify

# app = Flask(__name__)

# # Fake users list (database baad mein lagayenge)
# users = []

# @app.route('/health')
# def health():
#     return jsonify({"status": "healthy"}), 200

# @app.route('/register', methods=['POST'])
# def register():
#     return jsonify({"message": "User registered!"}), 201

# @app.route('/login', methods=['POST'])
# def login():
#     return jsonify({"message": "Login successful!"}), 200

# if __name__ == '__main__':
#     app.run(host='0.0.0.0', port=5000)
