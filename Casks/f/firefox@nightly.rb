cask "firefox@nightly" do
  version "164.0a1,2026-12-22-09-55-17"

  language "ca" do
    sha256 "082c1c03e6e99e592ae785e6bd4baee34a3cd8c0980ea99ddc5eca2879ffc180"
    "ca"
  end
  language "cs" do
    sha256 "c35f4dbabb3a9b9f76717fe498631212f004b3a0c3a25d072713457e054f9a26"
    "cs"
  end
  language "de" do
    sha256 "635cf841e4c9eb0928eb661521a0a8bec46367ff9d56d7f9f3035fbcb21d93f9"
    "de"
  end
  language "en-CA" do
    sha256 "5825e324f7af328f5b4fee719418fde411201964c7fa32c2d4f53ebd18f4c6ec"
    "en-CA"
  end
  language "en-GB" do
    sha256 "876a75074d42b5faf85c12d6b4c5875422cf62dd043b7871f8512edf1f0f3cdc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "04d8e45580c38445f36695df5f328ebf285c11401e56ca8a1e8c3fdb528cc8c6"
    "en-US"
  end
  language "es" do
    sha256 "53570c26044fa471c7be3e0f973c9dd5b8c618018940fe2faf0ecefdd5dd6b3b"
    "es-ES"
  end
  language "fr" do
    sha256 "4e7788e370e5baa2292a6e575c5970739f69614177bdfa3ed0ee6666b5be9933"
    "fr"
  end
  language "it" do
    sha256 "9108fb0a3da4c4a326d0b97eb03ec9980207c922eb32da34896378c6f51eef82"
    "it"
  end
  language "ja" do
    sha256 "a3dc7a28f17585dd7c58b842bf7ebdbf2ebcca449f4c2ff8e63973ba3220766f"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "9196ad94f1205a5091370a080a1c44fa50b83662d6b8def4a662cbb93082cc1d"
    "ko"
  end
  language "nl" do
    sha256 "88e70044ea5810d4047303c438dce86cfaa25d42970c3cd4c738b6b87a4dfb9d"
    "nl"
  end
  language "pt-BR" do
    sha256 "d635cbfa29a9e5d7148358e54049d1e8471ded0cc1fd676d44da6187ae503630"
    "pt-BR"
  end
  language "ru" do
    sha256 "b5edc08ad8d26ae52d9fa4dbed498216ec9e7adc7c5362f609011bf039c30097"
    "ru"
  end
  language "uk" do
    sha256 "a1500b998aab643df63842bb3f03c456f803522ef51c612468976ad562e300cf"
    "uk"
  end
  language "zh-TW" do
    sha256 "de659c23c65d58d7874c464c45996f68b3114281a116a05a4ed0fbaa8623c1e1"
    "zh-TW"
  end
  language "zh" do
    sha256 "ebaaa95c17fda50b7316ef2a137fb62bfddc46d5866df6aafdd38b4f019a37e4"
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
