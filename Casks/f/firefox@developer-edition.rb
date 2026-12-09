cask "firefox@developer-edition" do
  version "163.0b2"

  language "ca" do
    sha256 "ea727c37492a2117f6047a19653fd37862ef3d8032abcde8772144ea559a6e6c"
    "ca"
  end
  language "cs" do
    sha256 "63ee3840f68280e024cba261d58b711e5f8d10a7d62a1cdcde9dee9a695ba270"
    "cs"
  end
  language "de" do
    sha256 "b1935c2f4f1af1462523844ad3c01db3001b14f31852614b87c4278f2f8fd971"
    "de"
  end
  language "en-CA" do
    sha256 "fc60e2b57970bd4a5e55d59aa1e2d4500e93e94ae333698c47511f7a827c79e5"
    "en-CA"
  end
  language "en-GB" do
    sha256 "a18df8b87d53b1ea964d8bcb2e58efbd76a409a9d7b55dcb8567eb81abd7c279"
    "en-GB"
  end
  language "en", default: true do
    sha256 "acdfd70ebeee27350114bcee8ed58c25cd033cbbcad98f0c36986d3d71607f13"
    "en-US"
  end
  language "es" do
    sha256 "9fbfdd96f1206126edadcdcc2a453f007015037244c57156cbe1e89d05954e63"
    "es-ES"
  end
  language "fr" do
    sha256 "e6319853f31c4d5c2c835b667305ace4a74c02f74b21fb5f5e73bacb697efb2d"
    "fr"
  end
  language "it" do
    sha256 "c452daae32459b1995bf4f5c365415e3da7312eb02712a79f52c67bc02386a11"
    "it"
  end
  language "ja" do
    sha256 "db281acd2daed99370e3265ce6cc7df2cae8e163472bf26479efec3598e3c209"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "a2468e8219ac26fad9d04af914292b9c2eaa1ca62e6c3438f6d4d7f94a974967"
    "ko"
  end
  language "nl" do
    sha256 "71b51ba85f11f673de30303c3ffd85032037c22432f167f5c9c928e39364bcd3"
    "nl"
  end
  language "pt-BR" do
    sha256 "d59eb5dadf68a9611fd45385f44efe81d0939a1a07993393ee223f0cb6170ad4"
    "pt-BR"
  end
  language "ru" do
    sha256 "946523bb5e27ef40f0778a1ba7f95c79599ed744a016bbcea2c70d3095ee2da9"
    "ru"
  end
  language "uk" do
    sha256 "0d67bae88119f9b04dca30b718ef9fa1873e16f1c72e624f0025fe5efc3cad61"
    "uk"
  end
  language "zh-TW" do
    sha256 "3fde15b7c29e6857f1b7d3144acc3f77b1b3a7bc57cc57a7055fa3a1bdeaffac"
    "zh-TW"
  end
  language "zh" do
    sha256 "ee3dda8bdd93ce739e077e6e7ef2483bf63e2c7147aeff689d67af33b6e23537"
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
