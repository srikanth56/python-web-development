# Project Structure Overview

This document outlines the architecture and file structure of the Python Web Application. 
The application follows an industry-standard Flask application factory pattern, separating logic into clear, maintainable modules.

```text
PythonApps/
│
├── app/                       # The core application package
│   ├── __init__.py            # Application factory, initializing extensions (Flask, DB, LoginManager)
│   ├── forms.py               # WTForms classes (RegistrationForm, LoginForm) used for frontend validation
│   ├── models.py              # SQLAlchemy database models (User) including Flask-Login Mixins
│   ├── routes.py              # URL routing, authentication logic, and endpoint handlers
│   │
│   └── templates/             # Jinja2 HTML templates
│       ├── base.html          # Foundational Bootstrap 5 master layout (navbar, messaging, structure)
│       ├── dashboard.html     # Protected dashboard visible only after authentication
│       ├── home.html          # Public landing page
│       ├── login.html         # Login interface
│       └── register.html      # Registration interface
│
├── tests/                     # Test suite directory
│   ├── conftest.py            # Pytest configuration, providing in-memory DB and application fixtures
│   └── test_auth.py           # Unit tests validating registration, login, and dashboard access
│
├── venv/                      # Python Virtual Environment (git-ignored)
│   └── ...                    # Isolated site-packages and scripts
│
├── .gitignore                 # Specifies files/folders Git should ignore
├── config.py                  # Core application configuration (Secret Key, Database URI)
├── README.md                  # Comprehensive guide for running, testing, and deploying the app
├── requirements.txt           # Explicit Python dependencies pip list (Flask, SQLAlchemy, etc.)
├── run.py                     # Entry point to execute the application locally
└── setup_and_run.bat          # Windows batch script for one-click environment setup and server execution
```

## Architectural Highlights

### 1. Application Factory (`app/__init__.py`)
The application is instantiated globally here and bound to extensions. This avoids circular imports and allows for easy swapping of configurations (e.g., between Development `config.py` and Testing `conftest.py`).

### 2. Separation of Concerns
- **Routing** (`app/routes.py`): Handles exclusively HTTP requests and responses.
- **Database** (`app/models.py`): Handles exclusively data abstraction.
- **Validation** (`app/forms.py`): Handles exclusively form parsing and error messaging.

### 3. Bootstrap 5 Frontend
The frontend uses standard HTML5. By inheriting from `base.html`, all templates automatically share CSS framing, navigation logic, and Flask flash-message rendering.
