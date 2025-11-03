# Facebook App Creation Guide (No Business Required)

## 🚀 Quick Start - Consumer App

### Step 1: Choose the Right App Type
When you see the "What do you want your app to do?" screen:

✅ **SELECT: Consumer**
- Description: "Build an app that allows people to log in with Facebook"
- ❌ DON'T select "Business" unless you have a verified business

### Step 2: App Details
```
App Name: Flutter Application 1
App Contact Email: your.email@gmail.com
Purpose: Yourself or your own business
```

### Step 3: What You'll Get
- **App ID**: A number like `1234567890123456`
- **App Secret**: A long string (keep this private!)
- **Client Token**: Another long string

## 🛠️ Development Mode Benefits

Your app starts in **Development Mode** automatically:
- ✅ Works for testing and development
- ✅ Up to 100 test users allowed
- ✅ No business verification needed
- ✅ Perfect for learning Flutter + Firebase

## 📱 For Your Flutter App

1. **App Type**: Consumer
2. **Platforms to Add**:
   - Android (if targeting Android)
   - iOS (if targeting iOS)
3. **Products to Add**:
   - Facebook Login

## 🔧 Configuration Steps

1. **Add Facebook Login Product**:
   - Go to Products → Add Product
   - Find "Facebook Login" → Set Up

2. **Configure Settings**:
   - Valid OAuth Redirect URIs: `https://YOUR_FIREBASE_PROJECT.firebaseapp.com/__/auth/handler`
   - Valid Domains: Your app domain

3. **Add Platform**:
   - **Android**: Package name from your AndroidManifest.xml
   - **iOS**: Bundle identifier from your Info.plist

## 🎯 No Business Verification Needed!

- Consumer apps don't require business verification
- Development mode works immediately
- You can publish later if needed (but not required for personal use)

## 📞 If You're Stuck

- Use "Consumer" app type
- Keep app in Development mode
- Only add yourself as a developer/tester initially
- You can invite friends as testers later (up to 100 people)

## ✅ Success Indicators

You've done it right if:
- You can see your App ID in the dashboard
- Facebook Login product is added
- App shows as "In Development"
- No business verification requests