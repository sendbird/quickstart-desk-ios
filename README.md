# Sendbird Desk for iOS sample

![Platform](https://img.shields.io/badge/platform-iOS-orange.svg)
![Languages](https://img.shields.io/badge/language-Swift-orange.svg)

## Introduction

Built with Sendbird Chat platform, Sendbird Desk is a live chat customer support that offers customer satisfaction through enhanced engagement. Through its integration, Desk SDK for iOS enables you to easily customize your ticketing support system with a UI theme, thereby elevating your overall customers’ experience. For example, you can modify the inbox - a management tool and storage unit for the agents’ and tickets’ conversations - to fit within your color scheme and layout.

### More about Sendbird Desk for iOS

Find out more about Sendbird Desk for iOs on [Desk for iOS doc](https://sendbird.com/docs/desk/v1/ios/getting-started/about-desk-sdk). If you need any help in resolving any issues or have questions, visit [our community](https://community.sendbird.com).

<br />

## Before getting started

This section shows you the prerequisites you need for testing Sendbird Desk for iOS sample app.

### Requirements

- iOS 13.0 or later
- Swift 5.10 or later
- [Sendbird Chat SDK](https://github.com/sendbird/sendbird-chat-sdk-ios) for iOS 4.25.0+
- [Sendbird UIKit SDK](https://github.com/sendbird/sendbird-uikit-ios) for iOS 3.20.0+

### Try the sample app using your data 

Create or select a test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). In [AppDelegate.swift](QuickStart/AppDelegate.swift), replace `<#YOUR_APP_ID#>` with your test App ID in double quotes.

> Note: After creating the Sendbird application, please be sure to contact [sales](https://get.sendbird.com/talk-to-sales.html) to enable the **Desk** menu onto the dashboard. Currently, Sendbird Desk is available only for **free-trial** or **Enterprise** plans.

## Configure guest login

The Desk sample signs in with a user ID and nickname without sending an access token. Enable guest login for the Desk test application you configured above.

**Guest login is off by default for new Sendbird applications.** Enable it only for a test application when signing in without a token. Never enable it in production for this sample.

| Setting | Default | For sign-in without a token |
| --- | --- | --- |
| Access token permission | Deny login | Read & Write |

Use a test user ID that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

To preview the change, replace `--yes` with `--dry-run`.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes
```

### Option 2. Use the Sendbird Dashboard

Select your test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**. Under **Access token permission**, select **Read & Write** and click **Save**.

### After testing

Restore the previous access token permission. To return to the default, select **Deny login** and click **Save**, or run this command for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
```

<br />

## Getting started

This section explains how to install Desk SDK for iOS before testing the sample app. If you're familiar with using external libraries or SDKs in your projects, installing the Desk SDK will be an easy and straightforward process.

### Install Desk SDK for Quickstart

#### - CocoaPods

1. Open a terminal window. Navigate to the project directory, and then open the Podfile by running the following command

```bash
$ open Podfile
```

2. Make sure that the `Podfile` includes the following:

```bash
# Uncomment the next line to define a global platform for your project
platform :ios, '13.0'

target 'YOUR_PROJECT' do
    # Uncomment the next line if you're using Swift or would like to use dynamic frameworks
    use_frameworks!
    
    # Pods for YOUR_PROJECT
    # Desk
    pod 'SendBirdDesk'
    # UIKit
    pod 'SendBirdUIKit'

end
```

3. Run `pod install`.

4. Open `QuickStart.xcworkspace`.


### Install Desk SDK for iOS

You can install the Desk SDK through either [CocoaPods](https://cocoapods.org/), [Carthage](https://github.com/Carthage/Carthage) or [Swift Package Manager](https://www.swift.org/package-manager/).

#### - CocoaPods

1. Create or edit your `Podfile`

```bash
# Uncomment the next line to define a global platform for your project
platform :ios, '13.0'

target 'YOUR_PROJECT' do
    # Uncomment the next line if you're using Swift or would like to use dynamic frameworks
    use_frameworks!
    
    # Pods for YOUR_PROJECT
    pod 'SendBirdDesk'

end
```
2. Run `pod install`.
3. Open `QuickStart.xcworkspace`.

#### - Carthage

1. Add `SendBirdDesk` and `SendbirdChatSDK` into your `Cartfile` as below:

```bash
github "sendbird/sendbird-desk-ios-framework"
github "sendbird/sendbird-chat-sdk-ios"
github "sendbird/sendbird-uikit-ios"
```

2. Install the `SendBirdDesk` framework through `Carthage`.

```bash
$ carthage update --use-xcframeworks
```

#### - Swift Package Manager

1. File -> Swift Packages -> Add package dependency...

2. Choose Package Repository as the SendbirdDesk repository with below link:
```bash
https://github.com/sendbird/SendBird-Desk-iOS-Framework.git
```

3. Select Up to Next Major rules and click the Next button to add the package.

<br />

## For further reference

Please visit the following link to learn more about Desk SDK for iOS: https://github.com/sendbird/SendBird-Desk-iOS-Framework
