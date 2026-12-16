
from flask import Flask, jsonify, render_template_string

app = Flask(__name__)

VERSION = "1.0.0"

HTML = """
<!DOCTYPE html>
<html>
<head>
    <title>AWS CI/CD Project</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eef2f7;
            color: #1e293b;
            text-align: center;
        }
        header {
            background: #172554;
            color: white;
            padding: 30px 15px;
        }
        .container {
            max-width: 650px;
            margin: 60px auto;
            padding: 35px;
            background: white;
            border-radius: 14px;
            box-shadow: 0 5px 20px #0001;
        }
        .status {
            color: #15803d;
            font-weight: bold;
        }
        .version {
            color: #2563eb;
            font-size: 20px;
        }
    </style>
</head>
<body>
    <header>
        <h1>AWS Native CI/CD Pipeline</h1>
        <p>TCS iON Applied Industry Project</p>
    </header>

    <div class="container">
        <h2>Welcome to Our Application!</h2>
        <p>Automated Build, Test and Deployment</p>
        <h3 class="status">Application Status: Running</h3>
        <p class="version">Application Version: {{ version }}</p>
        <p>Powered by Python Flask and AWS Cloud</p>
    </div>
</body>
</html>
"""

@app.route("/")
def home():
    return render_template_string(HTML, version=VERSION)

@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "AWS CI/CD Pipeline",
        "version": VERSION
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
