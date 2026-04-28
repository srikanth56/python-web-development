import pytest
from app.models import User
from app import db, bcrypt

def test_home_page(client):
    response = client.get('/')
    assert response.status_code == 200
    assert b"Welcome to PythonApp" in response.data

def test_user_creation(init_database):
    user = User.query.filter_by(username='testuser').first()
    assert user is not None
    assert user.email == 'test@example.com'

def test_register_user(client, app):
    response = client.post('/register', data=dict(
        username='newuser',
        email='new@example.com',
        password='newpassword',
        confirm_password='newpassword'
    ), follow_redirects=True)
    
    assert response.status_code == 200
    assert b'Your account has been created!' in response.data
    
    with app.app_context():
        user = User.query.filter_by(username='newuser').first()
        assert user is not None
        assert bcrypt.check_password_hash(user.password, 'newpassword')

def test_login_user(client, init_database):
    # Hash password correctly for the test DB
    hashed_password = bcrypt.generate_password_hash('correctpassword').decode('utf-8')
    init_database.password = hashed_password
    db.session.commit()
    
    response = client.post('/login', data=dict(
        email='test@example.com',
        password='correctpassword',
        remember=False
    ), follow_redirects=True)
    
    assert response.status_code == 200
    assert b'Logout' in response.data # Check if logged in (Logout link visible)
    assert b'Dashboard' in response.data

def test_dashboard_access_denied(client):
    """Test that unauthorized users cannot access the dashboard"""
    response = client.get('/dashboard', follow_redirects=True)
    assert b'Please log in to access this page.' in response.data # Default Flask-login message
    assert b'Login' in response.data
