# Python App - Full Stack Flask Project

This is a complete, industry-standard Python web application built with Flask for the backend, and HTML/CSS/JavaScript with Bootstrap for the frontend.

## Features
- **User Authentication**: Secure user registration, login, and logout.
- **Session Management**: Session timeouts and remember me functionality.
- **Database**: SQLite integrated using SQLAlchemy ORM.
- **Frontend Templates**: Beautiful Bootstrap 5 layouts for dashboards and forms.
- **Security**: Password hashing via Bcrypt, form validation and CSRF protection via WTForms.

## Installation

> [!TIP]
> **Quick Start (Windows)**: You can simply double-click the `setup_and_run.bat` file in your file explorer to automatically set up the environment, install dependencies, and launch the application!

### Manual Installation

1. Create a virtual environment:
   ```bash
   python -m venv venv
   ```
2. Activate the virtual environment:
   - On Windows (Command Prompt): `venv\Scripts\activate.bat`
   - On Windows (PowerShell): `.\venv\Scripts\Activate.ps1`
     - *Note: If you get a "running scripts is disabled" error in PowerShell, run this command first: `Set-ExecutionPolicy Unrestricted -Scope CurrentUser`*
   - On macOS/Linux: `source venv/bin/activate`
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Run the application:
   ```bash
   python run.py
   ```
5. Open your browser and navigate to `http://127.0.0.from1:5000/`.

## Testing

Run unit tests using Pytest:
```bash
pytest
```

## Deployment

To deploy this application:
1. Provision a server (e.g., Ubuntu on AWS/DigitalOcean).
2. Clone the repository and install dependencies.
3. Configure environment variables (`SECRET_KEY`, `DATABASE_URL`).
4. Set up an WSGI server like Gunicorn:
   ```bash
   pip install gunicorn
   gunicorn -w 4 run:app
   ```
5. Reverse proxy the application using Nginx.
