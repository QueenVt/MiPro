from flask import Flask,render_template

app = Flask("GlitchEstético")

@app.route("/")
def hello_word():
    return render_template("index.html")

if __name__ == "__main__":
    print("Starting server...", flush=True)
    app.run(debug=True, host="0.0.0.0", port=8080)