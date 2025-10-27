#!/bin/sh
# Nginx configuration generator with ACTIVE_POOL substitution

set -e

echo "=========================================="
echo "🚀 Nginx Configuration Generator"
echo "=========================================="
echo "Active Pool: ${ACTIVE_POOL}"
echo "=========================================="

# Validate ACTIVE_POOL
if [ -z "${ACTIVE_POOL}" ]; then
    echo "❌ ERROR: ACTIVE_POOL environment variable is not set!"
    exit 1
fi

if [ "${ACTIVE_POOL}" != "blue" ] && [ "${ACTIVE_POOL}" != "green" ]; then
    echo "❌ ERROR: ACTIVE_POOL must be 'blue' or 'green', got: ${ACTIVE_POOL}"
    exit 1
fi

# Generate nginx configuration
echo "📝 Generating nginx configuration..."
envsubst '${ACTIVE_POOL}' < /etc/nginx/templates/nginx.conf.template > /etc/nginx/conf.d/default.conf

# Verify configuration
if [ ! -f /etc/nginx/conf.d/default.conf ]; then
    echo "❌ ERROR: Configuration file was not generated!"
    exit 1
fi

echo "✅ Configuration generated successfully!"
echo "=========================================="
echo "📄 Generated Configuration:"
echo "=========================================="
cat /etc/nginx/conf.d/default.conf
echo "=========================================="

exit 0