cask "thunderbird@daily" do
  version "164.0a1,2026-12-05-10-57-34"

  language "cs" do
    sha256 "393d4bb350a018b868acfb9a599f488b233b39745fa233687e40f7ecdfefb127"
    "cs"
  end
  language "de" do
    sha256 "46a5ac210471b6fe6b5d1356c6ee9004705b632632ac5fc153f025148d2cfd16"
    "de"
  end
  language "en-GB" do
    sha256 "f7a46ff356167e22df9eb637015e59533d5f94ff7e4ac67a963e32d76512a931"
    "en-GB"
  end
  language "en", default: true do
    sha256 "fbb31c5dedb765155c405038d14e0b6c0ee0400029172911ed6e9fa02d84f3db"
    "en-US"
  end
  language "fr" do
    sha256 "9bd88b35cc97a0d0df20eb053b279985981d560d501545ad6f8ad926223b8566"
    "fr"
  end
  language "gl" do
    sha256 "3bd4ce61df5f5be8c7181ecab5f2585ead2a287822fdf8ddb9d55dbb0cadefe8"
    "gl"
  end
  language "it" do
    sha256 "3c519b1e750153f548e629ac9d7041c4b4d0b99a8667b1bba4b70ae7cf070e99"
    "it"
  end
  language "ja" do
    sha256 "b7cc7c64248a0f27da5818eccd5142c17b8efe2b74a4051c28ad6d46a68a8da3"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "7037f2783b3c6a6e7580bbb5379bbeb89b799e093ba4ee8326ce2d81a79178b8"
    "nl"
  end
  language "pl" do
    sha256 "89501532e6141d3d8c93061041d9c8c9d089c9643f3421e7a0c532e6c1115bfb"
    "pl"
  end
  language "pt" do
    sha256 "145e2cc03b27f444b9bcac9a7201996ceff25eb9454394f79cfd12a0ccd73b4f"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "3af59898d58a772ec01afa67a9244b010c1363c3622c2b4ab5c2e2dafec7b5ac"
    "pt-BR"
  end
  language "ru" do
    sha256 "3ff73cbef44f68463f59a6e5d8ebff1b6f6d0a0064d2a202ab8bc1dacb7d963a"
    "ru"
  end
  language "uk" do
    sha256 "79788af5afe2a6acd501cfa78ff831bf76e65006fd4eab8941759caf4125ba19"
    "uk"
  end
  language "zh-TW" do
    sha256 "013b6d2ea6d3bc5ed3ffd0f1aa3590a520a28d8224e3b9f03d0f4245485a7aed"
    "zh-TW"
  end
  language "zh" do
    sha256 "1c64bb67b0a52ab61d77c88fd6cbe999a57500d602116b54344b2d518e232bb5"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/thunderbird/nightly/#{year}/#{month}/#{version.csv.second}-comm-central#{locale_suffix}/thunderbird-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Thunderbird Daily"
  desc "Customizable email client"
  homepage "https://www.thunderbird.net/#{language}/download/daily/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/thunderbird_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/thunderbird}i)
    strategy :json do |json, regex|
      version = json["LATEST_THUNDERBIRD_NIGHTLY_VERSION"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/thunderbird/nightly/latest-comm-central/thunderbird-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Thunderbird Daily.app"

  uninstall quit: "org.mozilla.thunderbird-daily"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.thunderbird*.sfl*",
        "~/Library/Caches/Mozilla/updates/Applications/Thunderbird*",
        "~/Library/Caches/Thunderbird",
        "~/Library/Preferences/org.mozilla.thunderbird*.plist",
        "~/Library/Saved Application State/org.mozilla.thunderbird*.savedState",
        "~/Library/Thunderbird",
      ],
      rmdir: "~/Library/Caches/Mozilla"
end
