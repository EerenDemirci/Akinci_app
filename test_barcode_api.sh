#!/bin/bash

# Barcode Processing API Test Script
# Kullanım: ./test_barcode_api.sh <barcode> [token] [mode] [product_id]

# Renkler
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# API Base URL
BASE_URL="https://pro.easytradetr.com"

# Parametreler
BARCODE=$1
TOKEN=$2
MODE=${3:-"recognize_with_quantity"}  # Default: recognize_with_quantity
PRODUCT_ID=$4

# Kontroller
if [ -z "$BARCODE" ]; then
    echo -e "${RED}❌ Hata: Barkod parametresi gerekli!${NC}"
    echo -e "${YELLOW}Kullanım:${NC} ./test_barcode_api.sh <barcode> [token] [mode] [product_id]"
    echo ""
    echo "Örnekler:"
    echo "  ./test_barcode_api.sh 1234567890123"
    echo "  ./test_barcode_api.sh 1234567890123 'YOUR_TOKEN'"
    echo "  ./test_barcode_api.sh 1234567890123 'YOUR_TOKEN' recognize_with_quantity"
    echo "  ./test_barcode_api.sh 1234567890123 'YOUR_TOKEN' recognize_with_quantity 123"
    exit 1
fi

if [ -z "$TOKEN" ]; then
    echo -e "${YELLOW}⚠️  Token belirtilmedi. Token olmadan test edilecek (401 hatası alabilirsiniz).${NC}"
    echo ""
fi

# Request body oluştur
BODY="{"
BODY+="\"barcode\": \"$BARCODE\","
BODY+="\"mode\": \"$MODE\""

if [ -n "$PRODUCT_ID" ]; then
    BODY+=",\"product_id\": $PRODUCT_ID"
fi

BODY+="}"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}🔍 Barcode Processing API Test${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${YELLOW}📋 Test Parametreleri:${NC}"
echo "  Barkod: $BARCODE"
echo "  Mode: $MODE"
if [ -n "$PRODUCT_ID" ]; then
    echo "  Product ID: $PRODUCT_ID"
fi
echo "  Endpoint: $BASE_URL/api/utils/barcode/process"
echo "  Method: POST"
echo ""

# Headers
HEADERS=(
    -H "Accept: application/json"
    -H "Content-Type: application/json"
)

if [ -n "$TOKEN" ]; then
    HEADERS+=(-H "Authorization: Bearer $TOKEN")
fi

# API çağrısı
echo -e "${YELLOW}🔄 API çağrısı yapılıyor...${NC}"
echo ""

RESPONSE=$(curl -s -w "\n%{http_code}" \
    --request POST \
    --url "$BASE_URL/api/utils/barcode/process" \
    "${HEADERS[@]}" \
    --data "$BODY")

# Response ve status code'u ayır
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
RESPONSE_BODY=$(echo "$RESPONSE" | sed '$d')

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}📥 Response${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${YELLOW}HTTP Status Code:${NC} $HTTP_CODE"
echo ""

# Status code'a göre renklendirme
if [ "$HTTP_CODE" -ge 200 ] && [ "$HTTP_CODE" -lt 300 ]; then
    echo -e "${GREEN}✅ Başarılı!${NC}"
    echo ""
    echo -e "${YELLOW}Response Body:${NC}"
    echo "$RESPONSE_BODY" | jq '.' 2>/dev/null || echo "$RESPONSE_BODY"
elif [ "$HTTP_CODE" -eq 401 ]; then
    echo -e "${RED}❌ 401 Unauthorized - Token gerekli veya geçersiz!${NC}"
    echo ""
    echo -e "${YELLOW}Response Body:${NC}"
    echo "$RESPONSE_BODY" | jq '.' 2>/dev/null || echo "$RESPONSE_BODY"
else
    echo -e "${RED}❌ Hata! (Status: $HTTP_CODE)${NC}"
    echo ""
    echo -e "${YELLOW}Response Body:${NC}"
    echo "$RESPONSE_BODY" | jq '.' 2>/dev/null || echo "$RESPONSE_BODY"
fi

echo ""
echo -e "${BLUE}========================================${NC}"

