
#!/bin/sh
set -eu

mkdir -p /data/mealie
chown -R "${PUID:-911}:${PGID:-911}" /data/mealie
chmod 0700 /data/mealie

exec /opt/mealie/bin/python - <<'PY'
import json
import os
from pathlib import Path

p = Path("/data/options.json")
options = json.loads(p.read_text()) if p.exists() else {}

ENV_MAPPING = {
    # General
    "base_url": "BASE_URL",
    "allow_signup": "ALLOW_SIGNUP",
    "require_login": "REQUIRE_LOGIN",
    "log_level": "LOG_LEVEL",

    # Database
    "db_engine": "DB_ENGINE",
    "postgres_user": "POSTGRES_USER",
    "postgres_password": "POSTGRES_PASSWORD",
    "postgres_server": "POSTGRES_SERVER",
    "postgres_port": "POSTGRES_PORT",
    "postgres_db": "POSTGRES_DB",

    # SMTP
    "smtp_host": "SMTP_HOST",
    "smtp_port": "SMTP_PORT",
    "smtp_from_name": "SMTP_FROM_NAME",
    "smtp_auth_strategy": "SMTP_AUTH_STRATEGY",
    "smtp_from_email": "SMTP_FROM_EMAIL",
    "smtp_user": "SMTP_USER",
    "smtp_password": "SMTP_PASSWORD",

    # OpenAI
    "openai_api_key": "OPENAI_API_KEY",
    "openai_base_url": "OPENAI_BASE_URL",
    "openai_model": "OPENAI_MODEL",
    "openai_enable_image_services": "OPENAI_ENABLE_IMAGE_SERVICES",
    "openai_send_database_data": "OPENAI_SEND_DATABASE_DATA",
}

# Preserve the existing secure registration default.
os.environ["ALLOW_SIGNUP"] = "false"

for opt_key, env_var in ENV_MAPPING.items():
    value = options.get(opt_key)

    if value is None or value == "":
        continue

    if isinstance(value, bool):
        value = str(value).lower()

    os.environ[env_var] = str(value)

    # Log configuration names without exposing values or secrets.
    print(f"[Mealie App] Applied {env_var}", flush=True)

os.execv("/app/run.sh", ["/app/run.sh"])
PY
