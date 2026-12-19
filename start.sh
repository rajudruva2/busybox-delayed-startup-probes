#!/bin/sh
set -eu

STARTUP_DELAY="${STARTUP_DELAY:-150}"

echo "Application initialization started."
echo "HTTP server will start after ${STARTUP_DELAY} seconds."

sleep "$STARTUP_DELAY"

mkdir -p /www
cat > /www/index.html <<'EOF'
<html>
  <body>
    <h1>BusyBox application is ready!</h1>
    <p>The application completed its startup delay.</p>
  </body>
</html>
EOF

echo "Application initialization completed. Starting HTTP server on port 8080."
exec httpd -f -p 8080 -h /www
