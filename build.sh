set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --no-input
pythom manage.py migrate