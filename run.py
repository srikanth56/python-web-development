from app import app, db
from app.models import User

@app.shell_context_processor
def make_shell_context():
    return {'db': db, 'User': User}

if __name__ == '__main__':
    with app.app_context():
        # Create database tables for our SQLite database
        db.create_all()
    app.run(debug=True)
