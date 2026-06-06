#!/bin/bash

# VPS Environment Configuration Script
# Adds AWS SES, Meta, and Google Ads credentials to /opt/pureleven/ai-engine/.env

VPS_HOST="192.46.213.140"
VPS_USER="root"
VPS_PASS="<VPS_PASSWORD>"
ENV_FILE="/opt/pureleven/ai-engine/.env"

# Credentials
AWS_SES_REGION="us-east-1"
AWS_SES_ACCESS_KEY_ID="<AWS_SES_ACCESS_KEY_ID>"
AWS_SES_SECRET_ACCESS_KEY="<AWS_SES_SECRET_ACCESS_KEY>"

META_CAPI_ACCESS_TOKEN="EAAJegujoiH8BRZAjjgBN7PTNmw5szs1VZBGnIV2Q84f4mveUUseip4aEH0uWEHuiHIYezDYxs3sVyh4I8V3EoN1Nbc4KvlbmfcJTneMZBaeZAbo9fd7uXLZAy6jYbbTyXRGJskOhJlNkSMouOPXLwrVqnl5GXSoMQFLrB2c1a4G4Ltmq8gq06Mdjzts0Mr2Li1AZDZD"
FACEBOOK_APP_ID="237007475595482"  # Pure Leven Exim
FACEBOOK_BUSINESS_ID="1234567890"  # TO BE UPDATED

GOOGLE_ADS_CUSTOMER_ID="7225234563"
GOOGLE_ADS_DEVELOPER_TOKEN="PENDING_TOKEN"  # TO BE PROVIDED
GOOGLE_ADS_CLIENT_ID="PENDING_CLIENT_ID"    # TO BE PROVIDED
GOOGLE_ADS_CLIENT_SECRET="<GOOGLE_ADS_CLIENT_SECRET>"   # OAuth 2.0 Client Secret

echo "🔧 Configuring VPS environment variables..."
echo "VPS: $VPS_HOST"
echo "ENV File: $ENV_FILE"
echo ""

# Create backup
echo "📦 Creating backup of .env..."
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" \
  "cp $ENV_FILE ${ENV_FILE}.backup.$(date +%s)"

if [ $? -eq 0 ]; then
  echo "✅ Backup created"
else
  echo "⚠️  Backup failed, but continuing..."
fi

# Add AWS SES config
echo "🔐 Adding AWS SES credentials..."
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" << 'ENDSSH'
cat >> /opt/pureleven/ai-engine/.env << 'ENDENV'

# AWS SES Configuration (for email_service.py)
AWS_SES_REGION=us-east-1
AWS_SES_ACCESS_KEY_ID=<AWS_SES_ACCESS_KEY_ID>
AWS_SES_SECRET_ACCESS_KEY=<AWS_SES_SECRET_ACCESS_KEY>
ENDENV
ENDSSH

if [ $? -eq 0 ]; then
  echo "✅ AWS SES credentials added"
else
  echo "❌ Failed to add AWS SES credentials"
fi

# Add Meta CAPI config
echo "🔐 Adding Meta CAPI credentials..."
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" << 'ENDSSH'
cat >> /opt/pureleven/ai-engine/.env << 'ENDENV'

# Meta/Facebook Configuration (for meta_audience_sync.py)
FACEBOOK_ACCESS_TOKEN=EAAJegujoiH8BRZAjjgBN7PTNmw5szs1VZBGnIV2Q84f4mveUUseip4aEH0uWEHuiHIYezDYxs3sVyh4I8V3EoN1Nbc4KvlbmfcJTneMZBaeZAbo9fd7uXLZAy6jYbbTyXRGJskOhJlNkSMouOPXLwrVqnl5GXSoMQFLrB2c1a4G4Ltmq8gq06Mdjzts0Mr2Li1AZDZD
FACEBOOK_APP_ID=237007475595482
FACEBOOK_BUSINESS_ID=1234567890
ENDENV
ENDSSH

if [ $? -eq 0 ]; then
  echo "✅ Meta CAPI credentials added"
else
  echo "❌ Failed to add Meta CAPI credentials"
fi

# Add Google Ads config (with placeholders)
echo "🔐 Adding Google Ads configuration (with placeholders)..."
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" << 'ENDSSH'
cat >> /opt/pureleven/ai-engine/.env << 'ENDENV'

# Google Ads Configuration (for google_audience_sync.py)
# ⚠️ These need to be filled in manually - see SETUP_GOOGLE_ADS_OAUTH.md
GOOGLE_ADS_DEVELOPER_TOKEN=PENDING_TOKEN
GOOGLE_ADS_CLIENT_ID=PENDING_CLIENT_ID
GOOGLE_ADS_CLIENT_SECRET=<GOOGLE_ADS_CLIENT_SECRET>
GOOGLE_ADS_CUSTOMER_ID=7225234563
ENDENV
ENDSSH

if [ $? -eq 0 ]; then
  echo "✅ Google Ads configuration added"
else
  echo "❌ Failed to add Google Ads configuration"
fi

# Verify the changes
echo ""
echo "✅ Verifying configuration..."
echo ""
sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_HOST" \
  "tail -30 $ENV_FILE"

echo ""
echo "📋 Configuration Summary:"
echo "✅ AWS SES: Region=us-east-1, Access Key=AKIA34..."
echo "✅ Meta CAPI: Token added, App ID=237007475595482"
echo "⏳ Google Ads: Placeholders added (requires manual setup)"
echo ""
echo "🚀 Next Steps:"
echo "1. Verify credentials are loaded: docker logs pureleven-ai-engine"
echo "2. Restart container: docker restart pureleven-ai-engine"
echo "3. Setup Google Ads OAuth: See SETUP_GOOGLE_ADS_OAUTH.md"
echo ""
