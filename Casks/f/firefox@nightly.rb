cask "firefox@nightly" do
  version "163.0a1,2026-11-29-21-35-59"

  language "ca" do
    sha256 "b6d619a63a341b987ba91fd4f5e07bc8cd11a23e54b4d434cc03a5d58b920cd3"
    "ca"
  end
  language "cs" do
    sha256 "daba196befcf79c5d5a860fd2c144cf596ad300510e4f95e32fcd7001b15446f"
    "cs"
  end
  language "de" do
    sha256 "d88fa4ff6fa861853a0b27f9e2daab64bfe09ea960d0120c057c7d6016e5aa7f"
    "de"
  end
  language "en-CA" do
    sha256 "1d7bb7274a6d619ff3d00ef96aaa46de6b6089ddd3aea058c33c3099b51c15a2"
    "en-CA"
  end
  language "en-GB" do
    sha256 "fbeb66aa28ad439274994d191faac57bec1c68653c9fc8d03feae88323dc9853"
    "en-GB"
  end
  language "en", default: true do
    sha256 "b1dd78d0f0a37a96b69ab1c4911b39122abb247571526ada2d06011ed8a1fb35"
    "en-US"
  end
  language "es" do
    sha256 "522ab92ab738d9d3b28b7c96f078d189ac781a8f76c8090732d42c17073c4082"
    "es-ES"
  end
  language "fr" do
    sha256 "051775099fc9522f630e7b77c8cfdb450f87a1ae3fdf840b5f30741310d0dede"
    "fr"
  end
  language "it" do
    sha256 "a7f313bf6fcc1dc75981aa436357eb63f4ad35b57f46b7e8158480d11bd07e7d"
    "it"
  end
  language "ja" do
    sha256 "36fe374cb4cbc8271fbcaf965162aef698b6c779fd878523f9d87d75700dc5f8"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "23f18c0dd67388bde641d287ab46ed275174cc8a21c531363c55979006b31510"
    "ko"
  end
  language "nl" do
    sha256 "41c03530f59ed82a1b29a6baa2fa72c81a2aa91e97bfdfffafa55d5ac509e8c4"
    "nl"
  end
  language "pt-BR" do
    sha256 "d6e8ec363df071aadc497a038e7b73ef847f09603db62da4079c6f8707ce3e81"
    "pt-BR"
  end
  language "ru" do
    sha256 "e2ceb9e001ffffa16283080dfbbebe74c78d7d270a1cc5285fa7d66e6576daf0"
    "ru"
  end
  language "uk" do
    sha256 "558ea57f27130d72dfee9200f120fbcb621ce1524fdb18cc32fb668180c6bbc2"
    "uk"
  end
  language "zh-TW" do
    sha256 "7df72fe385affef96a3472b38aca1eb927b01777b2e0b9ca9a7dbf8b9db63bba"
    "zh-TW"
  end
  language "zh" do
    sha256 "dc50982b9ad667a5528843881f60e4308348bf02349ee1e09dbeb529d56cbfd7"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/firefox/nightly/#{year}/#{month}/#{version.csv.second}-mozilla-central#{locale_suffix}/firefox-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Firefox Nightly"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#nightly"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/firefox}i)
    strategy :json do |json, regex|
      version = json["FIREFOX_NIGHTLY"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/firefox/nightly/latest-mozilla-central/firefox-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Nightly.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.nightly.plist",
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
