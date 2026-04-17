# ⚡ QUICK 5-MINUTE FIX

## Execute These 5 Commands (in order)

### 1️⃣ Reset Sample Users (phpMyAdmin SQL)
```sql
UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
WHERE email IN ('admin@example.com', 'john@example.com', 'jane@example.com');
```

### 2️⃣ Verify Password Updated (phpMyAdmin SQL)
```sql
SELECT email, LENGTH(password) FROM users;
```
**Expected**: All passwords = 64 characters

### 3️⃣ Stop Tomcat (Eclipse)
```
Right-click Tomcat → Stop
Wait until stopped
```

### 4️⃣ Start Tomcat (Eclipse)
```
Right-click Tomcat → Start
Wait until deployed (2-3 min)
```

### 5️⃣ Test Login
```
URL: http://localhost:8080/PubManagementSystem/login
Email: admin@example.com
Password: (leave blank)

Expected: Dashboard opens ✅
```

---

## 🧪 Then Test CRUD:

1. **Add Drink**
   - Click "Add New Drink"
   - Fill form
   - Submit
   - ✅ See new drink in list

2. **Edit Drink**
   - Click "Edit" on a drink
   - Change value
   - Submit
   - ✅ See updated drink

3. **Delete Drink**
   - Click "Delete"
   - Confirm
   - ✅ Drink removed from list

---

## 🚨 If Still Failing

Check Tomcat logs in Eclipse for errors:
- Window → Show View → Other → Server → Tomcat Console

Common errors and fixes:
- "ClassNotFoundException" → MySQL driver issue
- "Connection refused" → MySQL not running
- "Table doesn't exist" → Database not initialized

---

## ✅ Final Verification

All should work:
- [ ] Admin login (blank password)
- [ ] See dashboard
- [ ] See "Add New Drink" button
- [ ] Can add drinks
- [ ] Can edit drinks
- [ ] Can delete drinks
- [ ] Logout works

---

**Report back with the error message if something fails!** 📋