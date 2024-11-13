# iOS App Distribution to TestFlight

This README provides step-by-step instructions for preparing and publishing our app to TestFlight, allowing us to distribute it for testing.

## Prerequisites

1. **Apple Developer Program**: You need to be a member of the Apple Developer Program with access to App Store Connect.
2. **Provisioning Profile and Certificates**: Ensure that the provisioning profile and necessary certificates are configured in Xcode.

## Steps

### 1. Set Up Your App in App Store Connect

1. Go to [App Store Connect](https://appstoreconnect.apple.com) and sign in.
2. Select **My Apps** and click on the **+** icon to create a new app.
3. Complete the app details, including:
   - **Bundle ID** (it should match the one in Xcode),
   - **Primary Language**,
   - **SKU**,
   - **User Access**.

### 2. Prepare Your Xcode Project

1. Open your project in Xcode.
2. Ensure the **Bundle Identifier** in Xcode matches the one you created in App Store Connect.
3. Choose the **Release** scheme:
   - Go to **Product > Scheme > Edit Scheme**.
   - Under the **Build Configuration** dropdown, select **Release**.
4. Set the **Version** and **Build Number**:
   - Go to **General > Identity**.
   - Update the **Version** and **Build** numbers as needed.

### 3. Archive Your App

1. Select **Product > Archive** to build and archive the app.
   - Ensure the correct target device (Any iOS Device) is selected.
2. Once the archive completes, the **Organizer** window will open with the latest archive.

### 4. Upload to App Store Connect

1. In the **Organizer** window, select the archived build, then click **Distribute App**.
2. Choose **App Store Connect** as the distribution method.
3. Select **Upload** to initiate the upload process.
4. Follow the prompts:
   - Choose your export options (recommended: **Automatically manage signing**).
   - Select **Include app symbols** for easier debugging in case of crashes.
   - Complete the upload.

### 5. Configure TestFlight in App Store Connect

1. In App Store Connect, go to **My Apps** and select your app.
2. Navigate to the **TestFlight** tab.
3. Under **Builds**, add the new build you uploaded.
4. Configure testing groups:
   - Create **Internal Testing** groups for team members.
   - Add **External Testing** groups for users outside your organization (Apple will review the app if not previously reviewed).
5. Once added, TestFlight will notify users in each group via email with instructions on how to install and test the app.

### 6. Monitor Feedback and Manage Testing

1. In App Store Connect, you can view crash logs, feedback, and analytics data provided by TestFlight users.
2. Respond to feedback promptly and use the insights to refine the app for future versions.

---

This guide covers the primary steps to prepare, archive, and distribute an iOS app to TestFlight for testing purposes. Make sure to increment the **Build Number** for each new submission.
