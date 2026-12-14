cask "firefox@beta" do
  version "163.0b4"

  language "cs" do
    sha256 "fe24783cf0ef6dd41ddec2503ab8c56a5a29a4bd0d24445b824499282292134e"
    "cs"
  end
  language "de" do
    sha256 "cc24a050e02a8d62227bf2b1672c49952e8f8f71e61a34476cebb02873cd63ba"
    "de"
  end
  language "en-CA" do
    sha256 "10e8f70cea5d0e0a82d38c56187ab67b46e4c9fe28eafced1f4b366ae9089e09"
    "en-CA"
  end
  language "en-GB" do
    sha256 "516a3095d98f201944cbd9d0865c6e161ac598fe2206790abb16d4a46786e25f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "bc0f69ecc4ba7b14ef793880cb3174580b30f1195b9524ca61d390092897fe33"
    "en-US"
  end
  language "es-AR" do
    sha256 "ae4b26bb79014559187a7a8e6c0a7e3f7cd33121a3747846863e3fa8f90617be"
    "es-AR"
  end
  language "es-CL" do
    sha256 "946138bbb6a542e32b30a8bd3393d8f85f21d880ce677d78d5f75fb7b1c6de26"
    "es-CL"
  end
  language "es-ES" do
    sha256 "eb0a9bb19914c3da112d9c23fb441b384b60edbe49e5a5ee1aad21afb75c4bd9"
    "es-ES"
  end
  language "fi" do
    sha256 "877347efc66c7ab200f5b8c9ce3cfbd9bcb1f45fcde22d77b9854f1f2259fb93"
    "fi"
  end
  language "fr" do
    sha256 "e9a469c3ab489d4e2e4c6b1a3cda6fba7caa8333f648a1ba21faed938d25631c"
    "fr"
  end
  language "gl" do
    sha256 "ec5d6a4d25e5d2b5d89e55db6002705136d04802facb5b8a2278dae086da9ec7"
    "gl"
  end
  language "in" do
    sha256 "1852ee8380027ea0421ef80356690d05d10b7efc5ff7bd22058d07c9d137f538"
    "hi-IN"
  end
  language "it" do
    sha256 "236aaa5e3846080610779e5972ac4b470cf7297840ec545b16edeb3ea2530328"
    "it"
  end
  language "ja" do
    sha256 "7e0bbc5dafd52f83d5b2bdff01fd2abf5b5804cae32b8be45b6c3e5b58e6aa6a"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "cb0f6b7090d9e2db4c0774ae0618fb996c0d2d8005dbc1b70431499bf87aa5ae"
    "nl"
  end
  language "pl" do
    sha256 "fe380f49593dd177fcfaa472d79fb2b77108fa431916186ce990ae5ae466d28a"
    "pl"
  end
  language "pt-BR" do
    sha256 "b47eb96969f03361f3c4b28c7712f251f8860a6fd41bfa04d1e38507134c8992"
    "pt-BR"
  end
  language "pt" do
    sha256 "bb858cf81f7bd99c543d2accc606f4c05b21dbe0fa6fc81ed6e82799249c198b"
    "pt-PT"
  end
  language "ru" do
    sha256 "26f3d40d543ac9fbdbaa5a3de275ea54ea38e2286d557d919fed284d38429d7f"
    "ru"
  end
  language "uk" do
    sha256 "3b62c775bc8c21f07058108573b5c5b44458fa972f1cc249696a10930368fe3f"
    "uk"
  end
  language "zh-TW" do
    sha256 "6ab0fff527464d5b61c0e4ebf65de9e26204c238b7f553ed5eae2e717b9dd0d5"
    "zh-TW"
  end
  language "zh" do
    sha256 "24de1c9b5eb57d2659912a1a24c85b10496b7fd5d27731e63c866e30bfaea3da"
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
