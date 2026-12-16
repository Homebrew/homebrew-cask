cask "firefox@nightly" do
  version "164.0a1,2026-12-15-21-10-48"

  language "ca" do
    sha256 "c63f9b04f64941833bf755f3bc94405b3cb53192723dbb8ce66b1af6205522f2"
    "ca"
  end
  language "cs" do
    sha256 "3a363c6492aa6e8fdba283019d529b8eff5cae12ab499a87050bfd1f03a3a3c4"
    "cs"
  end
  language "de" do
    sha256 "528cc56ea211266fc19fc00b131e6d7f9c6bb46f8dfd93601d13be9e12c7faee"
    "de"
  end
  language "en-CA" do
    sha256 "166de08a13516457e78f7bc4808e3249f65a2471371104f65301dbfd74fe9e15"
    "en-CA"
  end
  language "en-GB" do
    sha256 "869d1e9bb2ea65f9920a16e7a7c40097c404b612c93e4decf8902b7d27f53ba4"
    "en-GB"
  end
  language "en", default: true do
    sha256 "57bd2183aac9b7cf6bdf05fe3f8a04196335e5033f0cf96be83f05d688a36b3f"
    "en-US"
  end
  language "es" do
    sha256 "ec79672880f27f4360dcdd04f856cdc55273dabc987bee5edca3318ba9f2b496"
    "es-ES"
  end
  language "fr" do
    sha256 "0bbaa2f6f135df360c864ed1d670977311601089318bc325df1c14be00b7835a"
    "fr"
  end
  language "it" do
    sha256 "db9fa7b6cbcc6bcc8aade4f66a00b0fcc6131e943547947ff83b0c943cef4413"
    "it"
  end
  language "ja" do
    sha256 "f324ceea5a29f1c1526e8ec632881ebc35d29eafa7f2e9df600f37b6307d6493"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "7fbf78fbf666bc1a6a3ddfed09def158d6aa1e43304f15680e90e62d23caeca2"
    "ko"
  end
  language "nl" do
    sha256 "b5470636cbd8470b1008c79ecaa318d926706d7097ae94dfc08908328c326123"
    "nl"
  end
  language "pt-BR" do
    sha256 "0617c422aa4ca6480b7646459b87705665a46da09eac1d82015c1ec328db1599"
    "pt-BR"
  end
  language "ru" do
    sha256 "3ad1aa36a614c59cd7a189a3220969900a366da6821005f63e4979aa4ffff8e0"
    "ru"
  end
  language "uk" do
    sha256 "fa53a5ff13d6204c37db45b317d7aba7083976ebbe82fa8f04a2a22988db79f6"
    "uk"
  end
  language "zh-TW" do
    sha256 "14004425a9a16c8c39b5a368213ea077319d8309d65a6b81531e0fe642a6ff9b"
    "zh-TW"
  end
  language "zh" do
    sha256 "203ed79fd640a7c028c35aa89ce557dfbea550842985512b0adea2b6597a6fdf"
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
