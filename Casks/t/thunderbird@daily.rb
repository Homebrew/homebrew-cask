cask "thunderbird@daily" do
  version "164.0a1,2026-12-31-10-45-06"

  language "cs" do
    sha256 "84f62d35bb08c913399f1b858b1984c0dd8805d7e2228198a9cd61197a8a23f6"
    "cs"
  end
  language "de" do
    sha256 "719bfecacdb8b4662d4106bea2a76cf64d85268dcca85ebdf772a4da5574f8fd"
    "de"
  end
  language "en-GB" do
    sha256 "b93b640ffe27eac60c9887af9a365bfd76053324e843ebd0fd36fb4a8ecd60ae"
    "en-GB"
  end
  language "en", default: true do
    sha256 "f9cd829509e1e66c2ee5fa869219631207b3f5e989a4c89dc175cf8e1e7a7b48"
    "en-US"
  end
  language "fr" do
    sha256 "35bd40d365f9e8fd002a8f6ffb1937043934f5b2527da88e011a0afc0af9c3a4"
    "fr"
  end
  language "gl" do
    sha256 "246f62bcf5d46340c08130b0b3c52c044fd799d4b6e3be56c236e42c484bfcab"
    "gl"
  end
  language "it" do
    sha256 "6054e530737b908e642c133916dfd6c4d7829b796b0aff1dcb3d3c951ac5a5ca"
    "it"
  end
  language "ja" do
    sha256 "acd44fedcb0b9c474f8e53d383933927216415ad35ca5ba3fb08f362f0260aaf"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "0f56aea9340bfb0ca49a732b856d5be1092b2a1c17af523b9372b6ad5ba44a39"
    "nl"
  end
  language "pl" do
    sha256 "046e7294999ca87ca83aeeff5263967f217be4ea7b9f691751ec34b859397000"
    "pl"
  end
  language "pt" do
    sha256 "f40487cbf6fb0715fe89609921d49fa0fc406f166938e0c0d7a6738886c701bd"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "1d65bbe0118cf5f9916c7eb2c2fa2425f7a309855693c3df5f76651a67fbe178"
    "pt-BR"
  end
  language "ru" do
    sha256 "7799a4513fd14723a8ae621e84b7b224d8b17d8a6a61f4cdbfa7cfdb7b19779a"
    "ru"
  end
  language "uk" do
    sha256 "c3e443d01bee2f93b7fe568fad396e5737f776fe3cf36447d99f6704837fce51"
    "uk"
  end
  language "zh-TW" do
    sha256 "90177e565c02fa6bf5ee63bcd9f6c63d247a2f5aa452396ab55250dba83b34d0"
    "zh-TW"
  end
  language "zh" do
    sha256 "b3b0a1a9215097ecaadb8230456022fe278be22fe8003215d20d81fac6e4c2bd"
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
