cask "firefox@developer-edition" do
  version "163.0b4"

  language "ca" do
    sha256 "b35997f9fab91b5853f9d171688421fbe577c0465e581798df2c8bedd776ada9"
    "ca"
  end
  language "cs" do
    sha256 "3717db02fe19817e2ecb6faf9e4fc71a47904cb16cb7c8125453cef44c389e40"
    "cs"
  end
  language "de" do
    sha256 "eb0fbcc678a51eba9f438e8b3c7240d127cc11bcab375dce4cd65e692f8acb72"
    "de"
  end
  language "en-CA" do
    sha256 "69a5014e5dfb69d484cf16cac6b16d6fee0f29d980dc7136f1c7d68184370a37"
    "en-CA"
  end
  language "en-GB" do
    sha256 "4d91c6b1ca455a32e7cf1f81fdde72de24416f7da799ce968222a8ace5935533"
    "en-GB"
  end
  language "en", default: true do
    sha256 "41cb0f6ab4c386b9d7538b3aeb404a907b79f09abfde9b3c68e3c8874b5cad54"
    "en-US"
  end
  language "es" do
    sha256 "af00c737866cd265d2de08baf4845092e9130f8916f3087a241d1117ab018e00"
    "es-ES"
  end
  language "fr" do
    sha256 "d05b624bc5ef08bc937593aca4ffa73243fa49657fee8888507f67d86fdb4767"
    "fr"
  end
  language "it" do
    sha256 "daa7ec0388c623eee594b011e42c8ed0e6d72fec4a1c8ea7a30b139d67798bee"
    "it"
  end
  language "ja" do
    sha256 "466e3ac99ba5dbe8fd9fee0405a8b10046be446c8333962a3cee75939a7f39bb"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "5b6b32ac558b62ebe5e389b0457aa6c2e87569a0991a58e32e637cae01e42c36"
    "ko"
  end
  language "nl" do
    sha256 "452446682ff768de6a7299295da1aa28026ca7cf337c681623528c406ffc4c31"
    "nl"
  end
  language "pt-BR" do
    sha256 "7da539526a4c76d8fe3fde5943f9d2bb8077945475fcdabb088ffe88762a004b"
    "pt-BR"
  end
  language "ru" do
    sha256 "ef3bf769283f7b19a1baa565b4434fb10027955b24582fb5cbf2dc8cdf743918"
    "ru"
  end
  language "uk" do
    sha256 "2a7aeb9f3884e46494d7377b5c4c7d239b9a2ff9dfe4c3f9c473409b4c60f3dc"
    "uk"
  end
  language "zh-TW" do
    sha256 "c459ddf240b57febfebd0baa3cd04903e67334100f9f89f00a1243d07e12e87f"
    "zh-TW"
  end
  language "zh" do
    sha256 "84f531b18fa7ba4bade4844dd70e8923ff8d12e318b06acaca5b71c60dca24a0"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/devedition/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Developer Edition"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/developer/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["FIREFOX_DEVEDITION"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Developer Edition.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.firefoxdeveloperedition.plist",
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
