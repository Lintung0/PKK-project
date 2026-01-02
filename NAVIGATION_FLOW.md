# 🧭 Navigation Flow System

## Auto-Redirect Berdasarkan Role

### 📋 **Flow Diagram**

```
User Access App
       ↓
   Check Token
       ↓
┌─────────────────┐
│   Has Token?    │
└─────────────────┘
       ↓
   ┌───Yes───┐        ┌───No────┐
   ↓         ↓        ↓         ↓
Verify Token  →    Show Login   →
   ↓                    ↓
Check Role         User Login
   ↓                    ↓
┌─────────┐        ┌─────────┐
│ Admin?  │        │Success? │
└─────────┘        └─────────┘
   ↓                    ↓
┌──Yes──┐ ┌──No───┐  ┌──Yes──┐ ┌──No───┐
↓       ↓ ↓       ↓  ↓       ↓ ↓       ↓
Admin   │ User    │  Check   │ Show    │
Dashboard │ Dashboard │ Role   │ Error   │
         ↓         ↓  ↓       ↓         ↓
    /admin/dashboard  │ Auto   │   Stay   │
                     │Redirect │ /login  │
                     ↓         ↓         ↓
                 Admin/User Dashboard
```

### 🔄 **Auto-Redirect Rules**

#### **1. Saat Aplikasi Load**
- ✅ **Ada Token Valid** → Redirect ke dashboard sesuai role
- ❌ **Tidak Ada Token** → Tetap di halaman current

#### **2. Setelah Login Berhasil**
- 👨‍💼 **Role: admin** → `/admin/dashboard`
- 👤 **Role: user** → `/user/dashboard`

#### **3. Akses Halaman Login/Register**
- 🔐 **Sudah Login** → Auto redirect ke dashboard
- 🚫 **Belum Login** → Tampilkan form

#### **4. Klik Logo Smoothies**
- 👨‍💼 **Admin** → `/admin/dashboard`
- 👤 **User** → `/user/dashboard`
- 🚫 **Guest** → `/products`

### 🛡️ **Route Protection**

```javascript
// Protected Routes
/user/dashboard     → Requires: user role
/admin/dashboard    → Requires: admin role

// Public Routes
/                   → Products page
/products          → Products page
/login             → Login form (redirect if logged in)
/register          → Register form (redirect if logged in)
```

### 🎯 **User Experience Flow**

#### **Scenario 1: New User**
1. Visit app → See products
2. Click "Login" → Login form
3. Enter credentials → Auto redirect based on role
4. See appropriate dashboard

#### **Scenario 2: Returning User**
1. Visit app → Auto redirect to dashboard
2. No need to login again
3. Direct access to features

#### **Scenario 3: Role-based Access**
- **User** tries to access `/admin/dashboard` → Redirect to `/login`
- **Admin** can access both user and admin features
- **Guest** can only see products and auth pages

### 🔧 **Implementation Details**

#### **AuthContext Features**
- JWT token management
- User role detection
- Auto token verification
- Persistent login state

#### **App.js Features**
- Route protection
- Auto-redirect logic
- Loading states
- Role-based navigation

#### **Navbar Features**
- Dynamic menu based on auth state
- Role indicator
- Smart logo navigation
- Styled logout button

### 📱 **Navigation States**

#### **Guest User**
```
Navbar: [Products] [Login] [Register]
```

#### **Logged User**
```
Navbar: [Products] [My Dashboard] [Hi, Name (role)] [Logout]
```

#### **Admin User**
```
Navbar: [Products] [Admin Dashboard] [Hi, Name (admin)] [Logout]
```

### ✅ **Testing Checklist**

- ✅ Auto redirect after login
- ✅ Role-based dashboard access
- ✅ Protected route enforcement
- ✅ Persistent login state
- ✅ Proper logout behavior
- ✅ Smart logo navigation
- ✅ Dynamic navbar updates

---

**Status**: ✅ **FULLY IMPLEMENTED**

Sistem navigasi sudah lengkap dengan auto-redirect berdasarkan role!
