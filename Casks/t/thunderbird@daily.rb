cask "thunderbird@daily" do
  version "164.0a1,2026-12-17-10-32-30"

  language "cs" do
    sha256 "fb289840aaca35d0b358b89d0b5b66404b981e0b9127086e7d9943995b80a978"
    "cs"
  end
  language "de" do
    sha256 "5502e3d458325be47a214aa50d6fadaccd6142427b8d201fdad931932a468975"
    "de"
  end
  language "en-GB" do
    sha256 "84503b6af823a651192633bec8a6ef7ebacf3f7adda85fcc44b314e3e9c847da"
    "en-GB"
  end
  language "en", default: true do
    sha256 "b8f6cabe746a754fd416fd27dc8799707f6f26c93c3345c3591253a053c25513"
    "en-US"
  end
  language "fr" do
    sha256 "9f3d33ea504d02dd4d64d1db41ba61f08a5e3d1ba48086cd61503466d0c9cea0"
    "fr"
  end
  language "gl" do
    sha256 "3f9fb8d02a4aedeb4022f1c75fa6de0357ae86cf9dc2a9e78e129988952bc553"
    "gl"
  end
  language "it" do
    sha256 "74299678f3cf78d28063a176603df7f4aecb5a8eec8a4ec479232720322a96fd"
    "it"
  end
  language "ja" do
    sha256 "7f6b86586e90db716b20d80e51a36aa256d98469c357c16495f739558242a8ba"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "c83e3abdf3ffcdc16693cfcc9aa0da54b0449ca43ed97fb4c061b032c5b1e25c"
    "nl"
  end
  language "pl" do
    sha256 "4e553ae8721ec8cc5525e8967a8aaf2b5516f44b67f5116cd036aa62759d63be"
    "pl"
  end
  language "pt" do
    sha256 "a49202d03d5abd662c87e966c127b8a9fb0d5a182ee3996bcd9f1bf574b60ad7"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "220c38e6a611d346ff452cd66b0592a7f0dde886a357acbfaf05b9cdb027f35a"
    "pt-BR"
  end
  language "ru" do
    sha256 "bd7ba9c646d7a8ad24a75920948a1a0fdd24a79823f9ddb9f6b740534e7a14d0"
    "ru"
  end
  language "uk" do
    sha256 "5d0771a45c255bfa394ba5d16a9819d3168e57c256544feba8690b7545461db2"
    "uk"
  end
  language "zh-TW" do
    sha256 "8828dc77158cb3755d9735946c0914d8820c19c3aac118c60a5f37e7fc3e20dd"
    "zh-TW"
  end
  language "zh" do
    sha256 "a636083130c454d0e928a414eb4d949a970c9f2b0e3218ccde12b26db5fed5f2"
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
