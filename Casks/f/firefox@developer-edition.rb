cask "firefox@developer-edition" do
  version "163.0b5"

  language "ca" do
    sha256 "74248f9de96856c6fc5acc6522e3706c421eb9820e96ac9672c05624d4d789a4"
    "ca"
  end
  language "cs" do
    sha256 "1442f3a4531251543c39a1581bdb5f4cd60d5c53ee4f0922d4716cbde59f5fe5"
    "cs"
  end
  language "de" do
    sha256 "4cd0be20ceef8296d7f9bba74a716c32ff4eccdadd7302c7215798bd3adb5e5c"
    "de"
  end
  language "en-CA" do
    sha256 "b32538d015105f2121dcaff9699b5d232cafd2fa4118ae01f66796c37e99faf3"
    "en-CA"
  end
  language "en-GB" do
    sha256 "665b814340b42cf5dc267893bac7823895913b457349c11088a42982dd8074dc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "83c665fcbe334517af51839672e1749e2721b4b19e724b501ab497157718aaf8"
    "en-US"
  end
  language "es" do
    sha256 "3319cfc3d1d8b123f8a1a218593149a9bd06e32a5be5a5112c45ee65c7e9c371"
    "es-ES"
  end
  language "fr" do
    sha256 "177a5ebf848c3d2cf3ed80cdf240a30ec962dac5c0ed9aa09584179cb1f09a6a"
    "fr"
  end
  language "it" do
    sha256 "1081af280635bc7a23a8d1e54402790686db479a7edad4c7bbeded7a2cc3fdd4"
    "it"
  end
  language "ja" do
    sha256 "1bf9d1383f17a1bb00ae57433d0b8408ee3139dd11a85d5e961cacc7b48d34ca"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "6315805908b1fc08219f9832c12c31a8198aefe4ff8de782639d0d349414c45f"
    "ko"
  end
  language "nl" do
    sha256 "2e825e4b4e7e49baaa222608d34b0a9ce558559305757e86a5e34a4f7d14f8a2"
    "nl"
  end
  language "pt-BR" do
    sha256 "cf4bc518cdebc7480b8fa712bfc2602acc576f07911eee40d8a575715ca95fa4"
    "pt-BR"
  end
  language "ru" do
    sha256 "2637f55163bea280cd47a1c6b4e743048f08ae18dee3777022bd6730639b9011"
    "ru"
  end
  language "uk" do
    sha256 "85e16015bd56befb323fd41661dbe05d26d8e584086ea925360590fe96cc7296"
    "uk"
  end
  language "zh-TW" do
    sha256 "1c38ca6e14ae58328e4d320d0bb515e6747de733dac8e9a56e23fd447164bfac"
    "zh-TW"
  end
  language "zh" do
    sha256 "e934f33c1c9bb01919672479bee7af226611b9acc9ecac9f7982ad8abaa34465"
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
