#!/bin/bash
# Deploy flow validation fixes to VPS

set -e

VPS_HOST="192.46.213.140"
VPS_USER="root"
VPS_PASS="<VPS_PASSWORD>"
CONTAINER_NAME="pureleven-ai-engine"

# Source files (local)
SOURCE_DIR="/Users/bthomas/Documents/pureleven_dev/anu-login/backend/app"

# Target path on VPS host (bind-mounted to /app/app in container)
TARGET_HOST_DIR="/opt/pureleven/ai-engine/app"

echo "=========================================="
echo "🚀 Deploying Flow Validation Fixes"
echo "=========================================="
echo ""

# Step 1: Copy files to VPS (directly to bind-mounted directory)
echo "📤 Copying files to VPS..."
sshpass -p "$VPS_PASS" scp -o StrictHostKeyChecking=no "$SOURCE_DIR/storage.py" "$VPS_USER@$VPS_HOST:$TARGET_HOST_DIR/storage.py" 2>&1
sshpass -p "$VPS_PASS" scp -o StrictHostKeyChecking=no "$SOURCE_DIR/ai/flow_helpers.py" "$VPS_USER@$VPS_HOST:$TARGET_HOST_DIR/ai/flow_helpers.py" 2>&1
sshpass -p "$VPS_PASS" scp -o StrictHostKeyChecking=no "$SOURCE_DIR/ai/conversation_state_manager.py" "$VPS_USER@$VPS_HOST:$TARGET_HOST_DIR/ai/conversation_state_manager.py" 2>&1
sshpass -p "$VPS_PASS" scp -o StrictHostKeyChecking=no "$SOURCE_DIR/ai/intent_router.py" "$VPS_USER@$VPS_HOST:$TARGET_HOST_DIR/ai/intent_router.py" 2>&1
sshpass -p "$VPS_PASS" scp -o StrictHostKeyChecking=no "$SOURCE_DIR/routes/wave02_wabis_routes.py" "$VPS_USER@$VPS_HOST:$TARGET_HOST_DIR/routes/wave02_wabis_routes.py" 2>&1

echo "✅ Files copied to VPS"
echo ""

# Step 2: Restart container
echo "🔄 Restarting FastAPI service..."
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" "docker restart $CONTAINER_NAME && sleep 2"

echo "✅ Service restarted"
echo ""

echo "=========================================="
echo "✨ Deployment Complete!"
echo "=========================================="
echo ""
echo "📋 Next Steps:"
echo "1. Monitor logs: docker logs -f $CONTAINER_NAME | grep FLOW"
echo "2. Test with scenarios:"
echo "   - Hi → Cardamom → Should show product"
echo "   - Hi → English please → Should select English"
echo "   - Hi → 1 → Should select option 1"
echo ""
echo "🔍 Audit trail:"
echo "   SELECT * FROM flow_audit WHERE phone='<phone>' ORDER BY timestamp DESC LIMIT 10;"
