# Smart Expense Manager — iPhone build kit

This is a source/build package, NOT an installable IPA. The included workflow builds an unsigned device IPA on GitHub's macOS runner. No Apple credentials are needed for the build.

1. Extract this ZIP on Windows. Create an empty repository at https://github.com/new (public only if you agree to publish the source; private usage is subject to quotas).
2. Install Git for Windows: https://git-scm.com/download/win. Open PowerShell in the extracted folder and run:

    git init -b main
    git add .
    git commit -m "Prepare iOS build"
    git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
    git push -u origin main

Replace the URL with your repository URL. If Git asks for author details use git config user.name and git config user.email. Authenticate with GitHub when prompted.
3. Open your repository > Actions > Build Smart Expense Manager IPA > Run workflow. If prompted enable Actions.
4. Open the successful run and download the Smart_Expense_Manager_iOS artifact. Extract it to get Smart_Expense_Manager.ipa.
5. To install, each recipient can use https://sideloadly.io/ on Windows/macOS, connect their iPhone, select the IPA and sign with their own Apple Account. Follow Sideloadly's device setup instructions. Free provisioning normally expires after seven days; refresh as needed. An unsigned IPA cannot be installed by tapping it.

App: Smart Expense Manager; scheme: Smart Expense Manager; bundle ID: in.psbishnu.smartexpense; deployment target: iOS 15.0; original web URL: https://psbishnu.github.io/Smart-Expense/index.html

Changes: added workflow, suppressed signing entitlements during build, guarded Firebase calls because the supplied Firebase configuration is a placeholder and initialization is disabled. Push notifications and associated-domain features are not expected to work with free personal signing. The original web URL and web application are unchanged. Voice, offline behavior and installation require device testing. No macOS compilation or signing was performed in this environment. If the workflow fails, download its log for troubleshooting.

For simple free distribution instead send the web URL and instruct users to open Safari > Share > Add to Home Screen (Open as Web App if shown).
