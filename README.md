# Ability Translate for iPhone

This folder is a small iPhone app that wraps the Ability Translate website (`Resources/index.html`).
It can't be built on Windows or Linux, so GitHub builds it for you on a free Mac in the cloud.

## 1. Build the .ipa on GitHub
1. Create a new repository on GitHub (public repositories get free Mac build time).
2. Upload everything in this folder. Check that the hidden `.github/workflows/build-ipa.yml` file made it.
   If it didn't, create it by hand: Add file, Create new file, name it `.github/workflows/build-ipa.yml`, paste in the contents of `build-ipa.yml`.
3. Open the repository's **Actions** tab, pick **Build IPA**, press **Run workflow**.
4. After about 5 minutes open the finished run and download **AbilityTranslate-ipa** from the Artifacts section. Unzip it to get `AbilityTranslate.ipa`.

## 2. Install it on your iPhone
Apple only lets apps install if they are signed, so use a free sideloading tool that signs the app with your own Apple ID:
- **Sideloadly** (Windows or Mac): plug in the iPhone, drag in the .ipa, enter your Apple ID, press Start.
- **AltStore** (Windows or Mac): installs the same way and refreshes the app automatically in the background.

Then on the iPhone: Settings, General, VPN & Device Management, tap your Apple ID, tap Trust.
With a free Apple ID the app expires after 7 days and must be reinstalled or refreshed. A paid Apple Developer account ($99 a year) lasts a year and is the only way to put it on the App Store.

## Notes
- Dictate doesn't work inside the app. Apple doesn't allow it in web views.
- To update the site later, replace `Resources/index.html` and run the workflow again.
