cask "firefox@nightly" do
  version "164.0a1,2026-12-12-21-48-17"

  language "ca" do
    sha256 "f3a995b946fe9837caf90a587db3e33bc641d791c4b471b011441b137cb5cda9"
    "ca"
  end
  language "cs" do
    sha256 "ec206a36d04ae50d7a1dcf6fff68e8ff89e746c8d71a7bf67115b0f72ea8de47"
    "cs"
  end
  language "de" do
    sha256 "6cc8e02d188e75103053281ed8f05e98d5bb2b31f3fd853ccc28622d78b085e3"
    "de"
  end
  language "en-CA" do
    sha256 "ed0e5e42894caf6d36f5a0d8abe2cd8cb90b2b3593d3293830174437524ddbef"
    "en-CA"
  end
  language "en-GB" do
    sha256 "6b08741f599361782bd01b606a4d10fd8dc8d9dc7cd5148b7e75e49d81c3bb51"
    "en-GB"
  end
  language "en", default: true do
    sha256 "33b9a0774713b988525c33d2f16b028d6b6be41aef80aaa58ed2cfa9f36670b8"
    "en-US"
  end
  language "es" do
    sha256 "2179780f6979422a4ac3d0c6a712b33050f7544a9899eea3bedfa84c8e167a0f"
    "es-ES"
  end
  language "fr" do
    sha256 "a103e640b8d066c9afd5b0e7e796dc9b4c906ab468d2eba4aa9ee8628f6edce2"
    "fr"
  end
  language "it" do
    sha256 "48468b3ef322f323a547bbc4347750a990a50cdb95d334585e21c123ef739a91"
    "it"
  end
  language "ja" do
    sha256 "81c8a319a43481743e67e43eef7e515ebd7d5844c990442b2a1094f66b3e66eb"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "3a4e3fd6e8b41600f9457de32b29e0f8303a33db54f3e80fd49568e514e088ac"
    "ko"
  end
  language "nl" do
    sha256 "517c3362e7385ea9fe6e942cc8d72fcf11f8d1f2d399c785be1fb94207d5b769"
    "nl"
  end
  language "pt-BR" do
    sha256 "4c05fd7640f16811bdca6f912ad20cc364d4308886634196f422a3f242b7075a"
    "pt-BR"
  end
  language "ru" do
    sha256 "7f842f91f1d9bf0660b2542af2fdf5f759cad7bf930388834a796191bb7e27de"
    "ru"
  end
  language "uk" do
    sha256 "4b33820fac6d225c3316da37cbb2051f8eedac0d92f26617dacaf18d3faf2e0c"
    "uk"
  end
  language "zh-TW" do
    sha256 "f2848a812d0f3cf383abe83b7cb2a8002d1daf6593f851fe22b15fb62f9b9022"
    "zh-TW"
  end
  language "zh" do
    sha256 "182812d62d130a797f341743e969a9beee251bd04eb05f8436beed6f8f9e416d"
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
