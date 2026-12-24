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
- [Sendbird UIKit SDK](https://github.com/sendbird/sendbird-uikit-ios) for iOS 3.33.0+

### Try the sample app using your data 

Create or select a test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). In [AppDelegate.swift](QuickStart/AppDelegate.swift), replace `<#YOUR_APP_ID#>` with your test App ID in double quotes.

> Note: After creating the Sendbird application, please be sure to contact [sales](https://get.sendbird.com/talk-to-sales.html) to enable the **Desk** menu onto the dashboard. Currently, Sendbird Desk is available only for **free-trial** or **Enterprise** plans.

## Create a test user

You don't need to change any security setting. Keep **Access token permission** on **Deny login**, which is the default for new applications. The sample signs in with an access token.

### 1. Create the user

Create `sample-alice` with an access token, in one of these ways. An access token works like a password: keep it out of your code, Git, and chats.

**Sendbird Dashboard** — Select your application in the [Sendbird Dashboard](https://dashboard.sendbird.com), go to **Users**, and click **Create user+**. Enter the user ID and a nickname, select **Issue access token**, and click **Create**. Copy the access token.

**Claude Code or Codex** — With the [Sendbird Client Plugin](https://tools.docs.sendbird.com/plugins/client) and the Sendbird CLI plugin installed, ask:

```text
In test app `YOUR_APP_ID`, create `sample-alice`. If the user exists, ask before issuing a new token. Save the access token to a private file outside this repository and tell me the path. Keep the token out of chat and Git. Leave the code and app settings unchanged.
```

**Sendbird CLI** — Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` with the IDs from the lists, and run the command. It saves the new user, including the access token, to a new private file.

```sh
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-alice --nickname sample-alice --issue-access-token true --secret-output ~/sample-alice.json --yes
```

The token is the `access_token` value in the file. Delete the file when you finish testing.

### 2. Sign in

Enter `sample-alice`, its access token, and a name on the login screen. One user is enough for the Desk sample, because an agent answers the ticket in the Dashboard. The sample doesn't store the token, so enter it again after you restart the app.

### In production

Your app gets the access token from your own server. The server checks who the user is and issues the token with the [Platform API](https://sendbird.com/docs/chat/platform-api/v3/user/creating-users/create-a-user). Never put a Platform API token in the app.

### If something doesn't work

- **Sign-in fails**: Check that the access token belongs to that user ID and that both are from the application whose App ID you use. A user ID without a token can't sign in while **Access token permission** is **Deny login**.
- **The CLI can't save the token**: `--secret-output` writes only to a new file. Use a path that doesn't exist yet.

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
