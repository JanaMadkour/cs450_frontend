from flask import Flask, request, jsonify, render_template
import sqlite3

app = Flask(__name__)

def get_db_connection():
    conn = sqlite3.connect('movies.db')
    conn.row_factory = sqlite3.Row
    return conn

@app.route('/')
def home():
    return render_template("index.html")

@app.route('/search')
def search_movie():
    title = request.args.get('title')

    conn = sqlite3.connect('movies.db')
    cursor = conn.cursor()

    cursor.execute("SELECT * FROM Movie WHERE Title = ?", (title,))
    result = cursor.fetchall()

    conn.close()
    return jsonify(result)

@app.route('/actors')
def get_actors():
    title = request.args.get('title')

    conn = sqlite3.connect('movies.db')
    cursor = conn.cursor()

    cursor.execute("""
        SELECT p.FirstName, p.LastName
        FROM Acts_In a
        JOIN Person p ON a.PersonID = p.PersonID
        JOIN Movie m ON a.MovieID = m.MovieID
        WHERE m.Title = ?
    """, (title,))

    result = cursor.fetchall()

    conn.close()
    return jsonify(result)

@app.route('/director')
def get_director():
    # FRONTEND IS READY — BACKEND TEAM MUST IMPLEMENT THIS QUERY
    name = request.args.get('name')
    return jsonify({"message": "Director search not implemented in backend database."})

if __name__ == '__main__':
    print(app.url_map)
    app.run(debug=True)

