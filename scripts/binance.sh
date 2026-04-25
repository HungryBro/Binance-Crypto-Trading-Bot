#!/usr/bin/env bash
# Binance API Wrapper for Trading Bot
# Requires: BINANCE_API_KEY, BINANCE_SECRET_KEY, BINANCE_BASE_URL

set -e

if [[ -z "$BINANCE_API_KEY" || -z "$BINANCE_SECRET_KEY" ]]; then
    echo "Error: BINANCE_API_KEY or BINANCE_SECRET_KEY not set."
    exit 1
fi

BASE_URL=${BINANCE_BASE_URL:-"https://api.binance.com"}

query_api() {
    local endpoint=$1
    local method=$2
    local params=$3
    local timestamp=$(date +%s000)
    local query_string="${params}&timestamp=${timestamp}"
    local signature=$(echo -n "$query_string" | openssl dgst -sha256 -hmac "$BINANCE_SECRET_KEY" | sed 's/^.* //')
    
    curl -s -X "$method" \
        -H "X-MBX-APIKEY: $BINANCE_API_KEY" \
        "${BASE_URL}${endpoint}?${query_string}&signature=${signature}"
}

case "$1" in
    account)
        query_api "/api/v3/account" "GET" ""
        ;;
    balance)
        # Simplified balance view
        query_api "/api/v3/account" "GET" "" | jq -r '.balances[] | select(.free|tonumber > 0 or .locked|tonumber > 0)'
        ;;
    ticker)
        curl -s "${BASE_URL}/api/v3/ticker/price?symbol=$2"
        ;;
    order)
        # Expects JSON or params for order
        # Usage: scripts/binance.sh order "symbol=BTCUSDT&side=BUY&type=MARKET&quantity=0.001"
        query_api "/api/v3/order" "POST" "$2"
        ;;
    open-orders)
        query_api "/api/v3/openOrders" "GET" "symbol=$2"
        ;;
    cancel-order)
        query_api "/api/v3/order" "DELETE" "symbol=$2&orderId=$3"
        ;;
    *)
        echo "Usage: $0 {account|balance|ticker SYMBOL|order PARAMS|open-orders SYMBOL|cancel-order SYMBOL ID}"
        exit 1
        ;;
esac
