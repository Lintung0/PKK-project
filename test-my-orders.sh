#!/bin/bash

echo "🧪 Testing My Orders Feature..."

# Login dan dapatkan token
echo "📝 Step 1: Login"
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:8081/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}')

TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
echo "Token: ${TOKEN:0:20}..."

# Test get orders
echo "📝 Step 2: Get My Orders"
ORDERS_RESPONSE=$(curl -s -X GET http://localhost:8081/api/user/my-orders \
  -H "Authorization: Bearer $TOKEN")

echo "Orders Response:"
echo $ORDERS_RESPONSE | jq '.' 2>/dev/null || echo $ORDERS_RESPONSE

# Buat order baru untuk testing
echo "📝 Step 3: Create New Order"
NEW_ORDER=$(curl -s -X POST http://localhost:8081/api/user/orders \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "nama_penerima": "Test User Dashboard",
    "kelas_alamat": "Jl. Dashboard Test No. 456",
    "catatan": "Order from dashboard test",
    "metode_pembayaran": "qris",
    "order_items": [{
      "product_id": 2,
      "qty": 1
    }]
  }')

echo "New Order Response:"
echo $NEW_ORDER | jq '.' 2>/dev/null || echo $NEW_ORDER

# Get orders lagi untuk melihat order baru
echo "📝 Step 4: Get Updated Orders"
UPDATED_ORDERS=$(curl -s -X GET http://localhost:8081/api/user/my-orders \
  -H "Authorization: Bearer $TOKEN")

echo "Updated Orders:"
echo $UPDATED_ORDERS | jq '.' 2>/dev/null || echo $UPDATED_ORDERS

echo ""
echo "✅ My Orders Feature Test Completed!"
echo ""
echo "🌐 Frontend: http://localhost:3000"
echo "📱 Test: Login → User Dashboard → My Orders section"
