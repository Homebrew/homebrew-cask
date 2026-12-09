cask "firefox@beta" do
  version "163.0b2"

  language "cs" do
    sha256 "f492b3cde9487871a7911b8d868f72d1d96b4897b6c1e2fd5f8a41cbdd80aee3"
    "cs"
  end
  language "de" do
    sha256 "8df9ca45d024425dc56c54d5a311b19eb9baca69e75598e6e1decf0e4566d747"
    "de"
  end
  language "en-CA" do
    sha256 "7fb4283375b89d24bfbd6afe1ea91a8a4ef8ab4974cb63caefa46d47ac6a935e"
    "en-CA"
  end
  language "en-GB" do
    sha256 "9f29aac153a99034ab2dba9c9648643f435c8e0e36d80ed04b907068d3814a69"
    "en-GB"
  end
  language "en", default: true do
    sha256 "c1d4888b5e0b9cc8b6232cd85dbadfd85c06fe038e5804dd0612ef0b031cdf66"
    "en-US"
  end
  language "es-AR" do
    sha256 "b288b0f95f8a8319d0d275a7561bc6641e7b2ed0e0d9eb3fd1433baa3b655c51"
    "es-AR"
  end
  language "es-CL" do
    sha256 "a6879c7e153f4509c4691ce413adceec21ee99b59b6d91ccf56f8e5bdb075a99"
    "es-CL"
  end
  language "es-ES" do
    sha256 "1df7f26b0859166d046a46188759b1a33a555ecc7884a797cf344c6a9abd5b41"
    "es-ES"
  end
  language "fi" do
    sha256 "0720583ee1f6397225f6ce016850d34a40a3e8fad0b92e9156f988189db38df7"
    "fi"
  end
  language "fr" do
    sha256 "7d31ba80816644866020704e30a7a8f2b6e47aecfbe64ea708098045266bc595"
    "fr"
  end
  language "gl" do
    sha256 "5cecd2f1b776e6991dcffba65c4c65ee5347aad5228eb206d9f1d9b73bb0122d"
    "gl"
  end
  language "in" do
    sha256 "f49c53470e261caef7e98311e627bd117d4eb9ec114fb1239e44ed5eeea84bf1"
    "hi-IN"
  end
  language "it" do
    sha256 "5fbb69dabad993c6c559c6c641bf9a83743c200787f62bc34749209e81474929"
    "it"
  end
  language "ja" do
    sha256 "ec611a4e2581e424982b44cf8f0ecb4767827aabd604c5bcc4d63041bf286006"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "4591fbee2a44234aaa13eb7ce8e5fb289705a50294433f56a16d78494a0aab91"
    "nl"
  end
  language "pl" do
    sha256 "cfeabde4266b6709a1dfda71190a0d301be0464b10104349e2d9b5a2d0e2218a"
    "pl"
  end
  language "pt-BR" do
    sha256 "7a3954adba9b7085dc48096e889bb514f65078c4ac76963f5b0fe10238149ad0"
    "pt-BR"
  end
  language "pt" do
    sha256 "eb2d0afd9a4d26de40099d5d51e2342c3036f4f1c07631fc9384726b8689de41"
    "pt-PT"
  end
  language "ru" do
    sha256 "b5588f8261557ba8c54660dfd3605f867a2d49b93d89f70038e1671806f407b8"
    "ru"
  end
  language "uk" do
    sha256 "f92a9c482cac410ac06ddf671cd23355587b1e1ec19e7790b2249bf1f5b78b4c"
    "uk"
  end
  language "zh-TW" do
    sha256 "8824c65be25f1a47ac1013ad220d65c023962f338a3beed728d261f4e7ea2405"
    "zh-TW"
  end
  language "zh" do
    sha256 "7b6f76e62a75b96e8816845d9a79d6609115fb350d18cfade503807a91658d6e"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Beta"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#beta"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["LATEST_FIREFOX_RELEASED_DEVEL_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "firefox",
    "firefox@esr",
  ]
  depends_on :macos

  app "Firefox.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.crashreporter",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.crashreporter.plist",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Saved Application State/org.mozilla.firefox.savedState",
        "~/Library/WebKit/org.mozilla.firefox",
      ],
      rmdir: [
        "~/Library/Application Support/Mozilla", #  May also contain non-Firefox data
        "~/Library/Caches/Mozilla",
        "~/Library/Caches/Mozilla/updates",
        "~/Library/Caches/Mozilla/updates/Applications",
      ]
end
