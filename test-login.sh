#!/bin/bash

echo "🧪 Testing Login & Redirect System..."

# Test 1: Login sebagai User
echo "📝 Test 1: Login sebagai User"
RESPONSE=$(curl -s -X POST http://localhost:8081/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}')

echo "Response: $RESPONSE"

# Extract token dan role
TOKEN=$(echo $RESPONSE | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
ROLE=$(echo $RESPONSE | grep -o '"role":"[^"]*"' | cut -d'"' -f4)

echo "Token: $TOKEN"
echo "Role: $ROLE"

# Test profile endpoint
echo "📝 Test 2: Profile Endpoint"
PROFILE=$(curl -s -X GET http://localhost:8081/api/user/profile \
  -H "Authorization: Bearer $TOKEN")

echo "Profile: $PROFILE"

# Test admin login (jika ada)
echo "📝 Test 3: Coba buat admin user"
ADMIN_REG=$(curl -s -X POST http://localhost:8081/api/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Admin User","email":"admin@example.com","password":"admin123","role":"admin","kelas":"Admin","alamat":"Admin Address"}')

echo "Admin Registration: $ADMIN_REG"

# Login sebagai admin
echo "📝 Test 4: Login sebagai Admin"
ADMIN_LOGIN=$(curl -s -X POST http://localhost:8081/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@example.com","password":"admin123"}')

echo "Admin Login: $ADMIN_LOGIN"

echo "✅ Testing completed!"
echo ""
echo "🌐 Frontend: http://localhost:3000"
echo "📡 Backend: http://localhost:8081"
echo ""
echo "Test credentials:"
echo "User: test@example.com / password123"
echo "Admin: admin@example.com / admin123"
