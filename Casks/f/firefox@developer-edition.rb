cask "firefox@developer-edition" do
  version "163.0b3"

  language "ca" do
    sha256 "4acebe958c117c59763323bf86006b82bb5de5c48aa0f9ac8553f42aaae1ef38"
    "ca"
  end
  language "cs" do
    sha256 "a0c52a21582b543676a6dc5988ba83c661cfa56aa0750afebfb9dc472b896f29"
    "cs"
  end
  language "de" do
    sha256 "38d20c1b226dbcb819b655954895eb77ff48080d95789ccaf115d257ac2adaf2"
    "de"
  end
  language "en-CA" do
    sha256 "2794734d04460bf0f2fd17589d496bd01d26104bc4161c27916416fd03aa57de"
    "en-CA"
  end
  language "en-GB" do
    sha256 "7199024f97b46e6a4640008eb70e68bd699777a5d85883ce7560ebd60fac31e0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "070d53f3cde400f4bb64fb7a1d92150eadb146b695f0509efcd44d3498436ab4"
    "en-US"
  end
  language "es" do
    sha256 "c28d0f6eecb1b085fdaab4d3ebd4cb683013107efa9b9deef91cef30edeb98e2"
    "es-ES"
  end
  language "fr" do
    sha256 "95e9bfda8bd5126c398fe415183dc64840416f87c1a46fb4f2fb18235d0322e1"
    "fr"
  end
  language "it" do
    sha256 "e950ccfbd1fcb403814cc195906439154cef074e2f42ea16f96be7019e96fdf1"
    "it"
  end
  language "ja" do
    sha256 "fe491480189fe9638730f0275836c07b86a4fbf08bf64462e626a49f194b358d"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "ac347736a967a465af7195f769aa8ef2d126dba52f8270c9713be3a09de24fce"
    "ko"
  end
  language "nl" do
    sha256 "c2b5b2010a149a57e205e21f56fb21c17023eabbe2374623ae4b6039b7760f0d"
    "nl"
  end
  language "pt-BR" do
    sha256 "65758ce5591df9db48b018300800ce181573db2d7cb240f80c729efc91067881"
    "pt-BR"
  end
  language "ru" do
    sha256 "06ea7a7906bdabb0a396cf5e51a0b8589e678129f3ee557cb20aa92a0093b040"
    "ru"
  end
  language "uk" do
    sha256 "1067fe6cefc0c42afcaf2079bb425fbd31b8a2454b5ef2f265d7361b6925324b"
    "uk"
  end
  language "zh-TW" do
    sha256 "e775ebdde6b88992fddf98e4f2ad67a47b1e6711fdef5e17ee6e70663625d8ee"
    "zh-TW"
  end
  language "zh" do
    sha256 "5fb0b470ed1fb785da8ae9595e58df2c10fad035515d736e7990d2d830e93816"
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
