# Weatherly - Django Weather App Template

Weatherly is a Django web app template for looking up current weather by city. It displays the temperature, conditions, humidity, and pressure, and keeps the five most recent successful searches.

## Requirements

- Python 3
- pip
- An OpenWeatherMap API key

## Installation

Run these commands from the folder containing `manage.py`.

### Windows (PowerShell)

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
Copy-Item .env.example .env
```

If PowerShell prevents virtual-environment activation, open Command Prompt and use:

```bat
.venv\Scripts\activate.bat
```

### macOS or Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
cp .env.example .env
```

## Configure API access

Get an API key from [OpenWeatherMap](https://openweathermap.org/api), then open `.env` and replace the placeholder values:

```dotenv
OPENWEATHERAPI_KEY=your_openweathermap_api_key
DJANGO_SECRET_KEY=replace_with_a_unique_secret
DJANGO_DEBUG=True
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1
```

Generate a Django secret key after installing the dependencies:

```bash
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

Paste the generated value as `DJANGO_SECRET_KEY`. Keep `.env` private; do not publish API keys or secret keys. The `.env` file is excluded from Git.

## Start the app

Apply the database migrations and start Django's development server:

```bash
python manage.py migrate
python manage.py runserver
```

Open [http://127.0.0.1:8000/](http://127.0.0.1:8000/) in your browser.

## Using the app

1. Enter a city name in the search box (for example, `Nairobi` or `London`).
2. Select **Search weather**.
3. View the current temperature, weather description, humidity, and pressure.
4. Successful searches appear in the **Recent searches** list.

An internet connection and a valid OpenWeatherMap API key are required to retrieve weather data.

## Customization

- Edit `templates/home/home.html` to change the page content and styling.
- Edit `home/views.py` to change weather lookup or search-history behavior.
- Edit `home/models.py` if you want to change the stored search data. After model changes, create and apply migrations:

  ```bash
  python manage.py makemigrations
  python manage.py migrate
  ```

## Deployment note

`python manage.py runserver` is for local development only. Before deploying, set `DJANGO_DEBUG=False`, use a new private `DJANGO_SECRET_KEY`, configure `DJANGO_ALLOWED_HOSTS` for your domain, and provide `OPENWEATHERAPI_KEY` through your hosting provider's environment settings. Do not deploy the example credentials.