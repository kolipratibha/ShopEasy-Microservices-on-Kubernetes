from flask import Flask, jsonify, request

app = Flask(__name__)

products = [
    {"id": 1, "name": "Laptop", "price": 50000},
    {"id": 2, "name": "Phone", "price": 15000}
]

@app.route('/health')
def health():
    return jsonify({"status": "healthy"}), 200

@app.route('/products', methods=['GET'])
def get_products():
    return jsonify({"products": products}), 200

@app.route('/products', methods=['POST'])
def add_product():
    product = request.json
    products.append(product)
    return jsonify({"message": "Product added!", "product": product}), 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)