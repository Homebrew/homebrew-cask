cask "firefox@developer-edition" do
  version "163.0b7"

  language "ca" do
    sha256 "a32e628f2ccc6f3bd10470fa081963c8c9688ccb421d51d216fc4561675b4fe1"
    "ca"
  end
  language "cs" do
    sha256 "efb1278437998702b1a4ee8bdb5b82d3a947fb69a7fe79a366f62e9089ed2f29"
    "cs"
  end
  language "de" do
    sha256 "749d0c3c5e15af21cdc499bbc97dd956857c6bf2a42cde6c2e2bdf62291f29f9"
    "de"
  end
  language "en-CA" do
    sha256 "c7109d277cd0404c7e39803e167e3b5731da8114713d23a200d6d194cb38e33b"
    "en-CA"
  end
  language "en-GB" do
    sha256 "1df714d07d9dd2675fa633da6f404d803266b343e6d63458bf4761e8377cf4d8"
    "en-GB"
  end
  language "en", default: true do
    sha256 "013c28dc8fbd00bf85d8c98ea7398de56db779523001684497d192ac78d2f236"
    "en-US"
  end
  language "es" do
    sha256 "79c4dc3272cd1a6718ff1766f1163606017389be2ee4bebdeef47aa94c193e25"
    "es-ES"
  end
  language "fr" do
    sha256 "6cb6ecd9bfdaf627e47d9e986d8fd7b8922b4370687ef12bb79d9c16298fbbf2"
    "fr"
  end
  language "it" do
    sha256 "f49ac18bdaa90fdd4a1e012e41f30fc58728e52a7b7c8ad81b22784d4176c413"
    "it"
  end
  language "ja" do
    sha256 "87642b44e98f7fb3fe39f67af37398ada9cbcc6b0f16df11f13a19349f044f2f"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "5380cc0975fbf2c75cc50e029eca7bd3ab78500af2b004f7a81d0e1f32628f12"
    "ko"
  end
  language "nl" do
    sha256 "c6239c2677fd5bc73c223d7c82182d72b51c0e8f9fc1cbd11032c0139d49e8c2"
    "nl"
  end
  language "pt-BR" do
    sha256 "3f49478e03331f400c899faa690282fd58ec800c1f47ce8adec5c0f34e4bc82d"
    "pt-BR"
  end
  language "ru" do
    sha256 "6cf1fd71fa1c4ce424181f24ecec3aa97b467063e390bd265044fe979da81e23"
    "ru"
  end
  language "uk" do
    sha256 "09900fd3fe4f679bb51b1145eeed163d4cca8ed9415d9b931e29077099939011"
    "uk"
  end
  language "zh-TW" do
    sha256 "12995f6dd76e817d92facb5fa4c35b6dc203d949798ce231dba6243bf5e2cef8"
    "zh-TW"
  end
  language "zh" do
    sha256 "0bcc8914cba0a470497853b908ca6fc11021586f4130c62d09cefdd7ce7ae441"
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
