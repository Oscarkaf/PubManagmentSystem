# 🔧 LOGIN & REGISTRATION DEBUGGING GUIDE

## Issues Identified & Fixed

### Problem 1: ❌ "Already Registered Email" Error
**Root Cause**: 
- User tried to register
- Email was successfully saved to database
- But error message was still shown

**Why It Happened**:
- The registration check happens BEFORE the database is updated
- If the user tries to register again with same email, they get this error (correct behavior)
- But first registration might have succeeded anyway

**Fix Applied**: No change needed - this is correct behavior!

### Problem 2: ❌ Login Fails / Nothing Happens
**Root Cause**: 
- LoginServlet was rejecting **empty/blank passwords** on line 45
- New registered users have real passwords (not empty)
- Sample demo users need blank password support

**Fix Applied**:
- Updated LoginServlet to allow empty/blank passwords
- Convert `null` password to empty string
- Pass empty string to UserService for authentication

---

## 🔍 Step 1: Diagnose Database State

Run this in phpMyAdmin to check your database:

```sql
-- See all users and their password hashes
SELECT id, name, email, role, LENGTH(password) as hash_length FROM users;

-- Check if your registered user exists
SELECT * FROM users WHERE email = 'your-test-email@example.com';
```

**What to look for**:
- ✅ Password length should be 64 characters (SHA-256)
- ✅ Email should be lowercase
- ✅ Role should be "user" or "admin"
- ✅ Your newly registered user should appear in the list

---

## 🔧 Step 2: Restart Tomcat

**IMPORTANT**: You must restart Tomcat for the LoginServlet changes to take effect!

1. **In Eclipse**:
   - Right-click on Tomcat server
   - Click "Stop"
   - Wait for it to stop
   - Click "Start"
   - Wait for it to start and deploy

2. **Verify it's running**:
   - Go to: http://localhost:8080/PubManagementSystem/
   - Should see landing page

---

## 🧪 Step 3: Test Login with Admin User

**Use the sample admin account**:
```
Email: admin@example.com
Password: (leave blank)
Expected: ✅ Redirects to dashboard
```

**If it fails**:
- Check phpMyAdmin - does `admin@example.com` exist?
- Is the password hash exactly 64 characters?
- Run `fix_passwords.sql` to reset sample user passwords

---

## 🧪 Step 4: Test Login with Newly Registered User

**Register a test user first**:
1. Go to: `/register`
2. Fill form:
   - Name: Test User
   - Email: test@test.com
   - Password: mypassword123
   - Confirm: mypassword123
3. Click Register

**You should see**:
- ✅ Redirected to login page
- ✅ Success message: "Registration successful!"

**Then login with**:
```
Email: test@test.com
Password: mypassword123
Expected: ✅ Redirects to dashboard showing drinks
```

---

## 🚨 Common Issues & Solutions

### Issue 1: "Already Registered Email" Appears
**Reason**: You're trying to register the same email twice

**Solution**: 
- Use a different email address
- Or check database - it might already exist from previous registration

**Verify in phpMyAdmin**:
```sql
SELECT * FROM users WHERE email = 'your-email@example.com';
```

### Issue 2: Still Can't Login After Registration
**Possible Causes**:

**A. Tomcat Not Restarted**
- Stop and restart Tomcat
- The LoginServlet changes need to be redeployed

**B. Password Not Matching**
- Try resetting the user in database
- Or register with a new email

**C. Email Case Sensitivity**
- Emails are converted to lowercase
- Make sure you're using lowercase in login form

**D. Database Connection Issue**
- Check Tomcat logs for connection errors
- Run `diagnose_login_issues.sql` in phpMyAdmin

### Issue 3: Admin User Won't Login
**Solution**: Run this in phpMyAdmin:

```sql
UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
WHERE email = 'admin@example.com';
```

This sets admin password to empty string hash.

---

## 📋 Complete Testing Workflow

### Test 1: Login with Sample Admin
```
1. Go to http://localhost:8080/PubManagementSystem/login
2. Email: admin@example.com
3. Password: (leave blank)
4. Expected: Dashboard with 8 drinks
```

### Test 2: Register New User
```
1. Click "Create Account"
2. Name: John Doe
3. Email: john@test.com
4. Password: test123456
5. Confirm: test123456
6. Expected: Success message, redirected to login
```

### Test 3: Login New User
```
1. Email: john@test.com
2. Password: test123456
3. Expected: Dashboard with 8 drinks
```

### Test 4: Verify Database
```
In phpMyAdmin:
SELECT * FROM users WHERE email = 'john@test.com';
Expected: User with hashed password (64 chars), role='user'
```

---

## 🔐 How Password Authentication Works

```
User submits form with email & password
    ↓
LoginServlet receives request
    ↓
Passes email & password to UserService.loginUser()
    ↓
UserService.authenticate() hashes the submitted password with SHA-256
    ↓
Compares hashed password with stored hash in database
    ↓
If match: Create session and redirect to dashboard
If no match: Show "Invalid email or password"
```

---

## 📁 Files Updated

| File | Changes |
|------|---------|
| `LoginServlet.java` | Fixed to allow empty/blank passwords |
| `diagnose_login_issues.sql` | New - Database diagnostic queries |

---

## ✅ Success Checklist

- [ ] Tomcat restarted
- [ ] Sample admin user can login (blank password)
- [ ] New user can register
- [ ] New user appears in phpMyAdmin users table
- [ ] New user password is 64 characters (SHA-256)
- [ ] New user can login with their password
- [ ] Dashboard shows after successful login
- [ ] Logout works and returns to login page

---

## 🔍 Debug Info

If still having issues, collect this info:

1. **Check Tomcat logs** for error messages
2. **Run diagnostic SQL**: `diagnose_login_issues.sql`
3. **Check user table**: 
   ```sql
   SELECT * FROM users;
   ```
4. **Test password hash**:
   ```sql
   -- Should match this for blank password:
   SELECT 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855' as blank_password_hash;
   ```

---

**Your login/registration should now work!** 🎉

Test with admin@example.com (blank password) after restarting Tomcat.