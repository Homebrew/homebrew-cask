cask "firefox@developer-edition" do
  version "163.0b1"

  language "ca" do
    sha256 "8fbdafda8b862565410a7b2d4d860f4290223fc5ba3a4a43bae6944faf28ef26"
    "ca"
  end
  language "cs" do
    sha256 "15aca0f4a441f5287313b0c43791e58fcb628c9069e66c9c2c90335f02d99d5d"
    "cs"
  end
  language "de" do
    sha256 "890547e460a8f5034ec9b78243641b140e568b1c289aa7c332b587e95345dc3e"
    "de"
  end
  language "en-CA" do
    sha256 "faeaa626ba75003ffb5def1c3d4ceb9b8cc20e5d9ca6be4e639198bf9cc50973"
    "en-CA"
  end
  language "en-GB" do
    sha256 "57246a8b20289c679d33fa2f76bf181be41f42fccc76a77dc71f13a4d9af725f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "edf7139d0de6ca2ff6d571bc43206eee251d70c3aa4e0edbcdf810494c7edb29"
    "en-US"
  end
  language "es" do
    sha256 "40bc5013ff8031e6f5315f6c2dda890e6cb9de3a02a5ee28e161b4640d0418c1"
    "es-ES"
  end
  language "fr" do
    sha256 "144264c5d0514490d31bda798cb34da16fe8c90defd0ded3f555d1cddd391a27"
    "fr"
  end
  language "it" do
    sha256 "0201766f7c4db6e07542f379b8cf5a2189cb7278a2264f4a57ab970967ad0a84"
    "it"
  end
  language "ja" do
    sha256 "56163a106ae9e84e1e18f834e193f1c4b478b2d8ccb134fa986c10485062c309"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "4ed2622bf9b7fd80da446ec528dedc2fe1bf478bdd083ae1c36a23336ccc6313"
    "ko"
  end
  language "nl" do
    sha256 "44c4230e56795068723770c86969680b07d42a40c9d8f891e7b7413545f6d5f3"
    "nl"
  end
  language "pt-BR" do
    sha256 "5ef0b63270c37ab71fadc3d61aa1300be76d539da318d3d3f1fb90365c87f62d"
    "pt-BR"
  end
  language "ru" do
    sha256 "ffc43f5d874ae7a2bf635eebee7ff1b3a614e560c67c78642d8a6ffbacff9e5b"
    "ru"
  end
  language "uk" do
    sha256 "faa05d38e51db5f242796b60a9a398fff1424e6342cc6ef67a02db54d9cc58f8"
    "uk"
  end
  language "zh-TW" do
    sha256 "0ebb87bc10a6290901d36810a41adf4122b509a0767cd94de8748facff0c5b68"
    "zh-TW"
  end
  language "zh" do
    sha256 "ec327184821e1d6c896e06c97a792d4f77f191f4474ccfa3e29b5b95ef206dd3"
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
