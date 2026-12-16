> [!important]
> I may not have free time so I also might be less active... (o_o)

<div align="center">
  <img width="180" height="180" src="metadata/en-US/images/icon.png">
 
  <h1>Emoticer</h1>

    "Emoti/k/er" — Revived Emotic

  **A fork from <a href="https://github.com/FuturisticGoo/emotic">Emotic</a>: The flutter app with emoticons, reaction images and fancy text styles.. this fork revive it with some development include Fixes & Features :)**
</div>

## ❇️ About

<img src="https://github.com/FuturisticGoo/emotic/blob/5b07913b99662cabeff3ba7a3fd09bb596a335c5/metadata/en-US/images/featureGraphic.png?raw=true" />

**It's Emotic**:
> An app showing a customizable list of emoticons and reaction images that can be copied to clipboard or shared for any use and list of Fancy text transforms that swaps plain text to styled one with Unicode letters which can be copied to clipboard for any use.. Just an alternative for those websites which do the same but available offline. since the app coded with Flutter/Dart, that should work on most platforms that supports (Tested on Android and Linux) <a href="https://github.com/FuturisticGoo/emotic/blob/main/README.md">...</a>

*Since Emotic is inactive back over a whole year! (◡︵◡)*

</p> So, This Fork was Created and Developed by me to revive Emotic with some New Improves and Fixes!
</p>
since I maintain this fork in my free time and this my first time deal with flutter ¯\(^_^)\
</p> I (personally) would develop JUST as I could

## ⭐ Features

**As Emotic (Owo)**
* A whole bunch of emoticons build-in for your perusal
* Add or modify emoticons
* Add multiple emoticons and tags at once
* Add your images or folder of images
* Add tags and notes to those images
* Search using tags and notes
* Reorder them to your liking
* Style your text with fancy transforms
* Import and export the database
* That's pretty much it :D

**More: The changes include new features & fixes of the fork are written on 
<a href="https://github.com/sup-25498/Emoticer/releases">Releases</a>**

## ℹ️ Release Info

There're two types of release:
| | Release | Nightly |
|-|-|-|
| **About** | The Stable, once after Nightly is tested and found to be fine | The Prerelease, contains early features and fixes pushed to <a href="/tree/nightly">nightly</a> branch before being stable
| **App Name** | Emotic | Emotic Nightly |
| **Package Name** | `sup.emotic` | `sup.emotic.nightly` |

and both spilt for each architecture
| Arch | For | Download File |
|-|-|-|
| armeabi-v7a | Older 32-bit phones | *...-armv7a.apk*
| arm64-v8a | Most devices: Phones & Tablets (64-bit) | *...-arm64.apk*
| x86_64 | Most emulators | *...-x86_64.apk*

On Nightly releases, there're two types of builds for download: 

#### Regular APKs (Build type `release`):
The regular app without debug stuff like getting logs, hot reload, etc. (Full recommended as you just want use the app normally..) The files that without `...-profile.apk` is `Emotic_Nightly-armv7a.apk`, `Emotic_Nightly-arm64.apk` and `Emotic_Nightly-x86_64.apk`

#### Profilable APKs (Build type `profile`):
The profile app that sits between debug and release which has some debugs stuff like getting logs but not fully as debug (recommended if you want getting some logs and tracing performance)
The other 3 files that with `...-profile.apk` in the name..

## 🔧 Building

Since this uses Flutter, you obviously need Flutter installed that compatible (3.41.9 recommended) or <a href="/README.md#alternatively">alternatively</a>

```bash
git clone https://github.com/Sup-25498/Emoticer
cd emoticer
flutter pub get
flutter gen-l10n
flutter build apk --release
```

> [!Note]
> Don't add `flutter gen-l10n`! If the repo, any fork or branch doesn't configure localization, check If <a href="/l10n.yaml">l10n.yaml</a> exists and `flutter_localizations` inside <a href="/pubspec.yaml">pubspec.yaml</a>

> [!Tip]
> You can change the build type if you wish, use `--debug` for build apk that able to debugging stuff like get logs or `--profile` for smth between debug and release build, also reduced size than debug one. both for development so If you don't need these, just keep `--release`

> [!Note]
> Use `--flavor=<flavor>` along with the build command (e.g. `flutter build apk --release --flavor=fdroid`), where flavor is either `fdroid` (unsigned), `independent` (signed, you have to use your own key properties file) or `debugs` (debug-signed, unsigned release with debug signing keys; for installable unsigned release) 

> [!Warning]
> `debugs` wouldn't work if the repo, any fork or branch doesn't have it, so check on <a href="/android/app/build.gradle">android/app/build.gradle</a>, under `productFlavors {`

> [!Note]
> I configured that app name with `fdroid` and `debugs` be "EmoticX" that on <a href="/android/app/src/">android/app/src</a> with each folder of them `AndroidManifest.xml`

### Alternatively

You can use github actions with workflow, *Steps:*

> [!Note]
> You'll should have log-in with your github account

1. Fork this repo

2. On the fork, at the default branch, Create new file under <a href="/.github/workflows/">.github/workflows</a>. The file extension should be .yml (e.g. `create-apk.yml`)

```yml
name: Build APK

on:
  workflow_dispatch:

jobs:
  build:
    steps:
      - name: Check out Code
        uses: actions/checkout@v4
        with:
          submodules: recursive

      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: 3.41.9

      - name: Install dependencies
        run: flutter pub get

      - name: Generate localizations/translations
        run: flutter gen-l10n

      - name: Build APK
        run: flutter build apk --release

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: emoticer-apk
          path: build/app/outputs/flutter-apk/*.apk
```

> [!Tip]
> I've recommend 3.41.9 flutter version since that works with me, you're free to change it but make sure that compatible with

> [!Note]
> Same points with this method

4. After the file created. On the fork. Go to **Actions** Tab, From the workflows list you would find your workflow so enter it with tap on it, than press "Run workflow" and Run it

This app should also work on most platforms Flutter supports (tested on Android and Linux), so go wild with emoticons on your obscure IRC channel, running on an obscure Linux distro ( ಠ‿<) 

## 🤝 Contributing

**Contributions are not welcome, VERY WELCOME!**
I don't have the full time to maintain this fork, so any contribution are truly valued (◕‿◕)♡

You can fork this repo, and commit the changes whether they're features or fixes and submit a pull request
</p> also since one of changes on this fork is the localization (OwO)<[🌐]
</p> So after making a fork, you would find translation strings under <a href="/lib/10n/">lib/10n</a>, You can add and update the languages you want
</p>
</p> ⚠️ Please read <a href="/CONTRIBUTING.md">CONTRIBUTING.md</a> & <a href="/lib/10n/README.md">lib/10n/README.md</a> before contributing!

## 📄 License

The assets used in this app, ie the emoticons, tags, are CC0 licensed.
</p> The Emotic project is GPL-3.0 licensed so this fork too.

## ❓ What does "Emoticer" means?

this "Emotic" along with "er", Emoticer. Emotic-er with keep pronunciation of "c" at "Emotic" on "Emoticer", the idea just took randomly from runner, reader and so on, just for difference

## ❤️ Last words

Emotic is one of the fav apps I've been using for whole year. Thank you so much, Futuristic Goo!
Once developer is reactive and Emotic back, If I available. The work here will be submit as pull requests
