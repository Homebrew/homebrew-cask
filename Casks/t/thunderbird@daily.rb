cask "thunderbird@daily" do
  version "163.0a1,2026-12-01-10-23-59"

  language "cs" do
    sha256 "c66718a7fb8bf19de4f2f0bd98fd735b0f8ab018bae113e34d545fae469d0154"
    "cs"
  end
  language "de" do
    sha256 "e5e23dcbf8b46fa842ec2fb959b4c9f83afa1c12675bc0141b15a7e54c1e7a8f"
    "de"
  end
  language "en-GB" do
    sha256 "cceeafae75668bb0ad7a8d73a359668a12fa24e5ca1ffdbf5be9a3e60a0314f0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "9130b6e974eb522a1cc86afcb94e10cf6bfa2c4a5a4df5c4e049ad020e74c9c0"
    "en-US"
  end
  language "fr" do
    sha256 "6599b0efee3fc5f9f4139f9a4c9a866b9f498eeda57ab27c8cffee764fa27d5a"
    "fr"
  end
  language "gl" do
    sha256 "cf65fa59ec2227a48bb6a1a2e8f2841bda6125696dd68d6e544e019b31ba63d8"
    "gl"
  end
  language "it" do
    sha256 "8cccd00ff5ef5b6e3f4a1a80e683278307655972c3d4443b689238f5bcd6b376"
    "it"
  end
  language "ja" do
    sha256 "bb27a119f04c30a6530897cbd4da9ff5770a9af43238626773a7abaad261b74c"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "1bb34b88a0ba512ce43971b53b6775faa2147e24fe272405b0472a0c63ed6a9f"
    "nl"
  end
  language "pl" do
    sha256 "0716187af648dbe99c27f5f0edd8341724200851513531671937bb57c74d5a4d"
    "pl"
  end
  language "pt" do
    sha256 "c006223a54274c8550ba5ab6fa6dffa50af0176492d235b9ad69d24daba6b126"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "a4015283f408a045b6d00a0f67b0e43c53437ae8207eecda58e4e1c39cf12da3"
    "pt-BR"
  end
  language "ru" do
    sha256 "00e425d5b0d2f0b5d3eb49c1fae152831dc9a2c6335b0e965b7504fdd6318a12"
    "ru"
  end
  language "uk" do
    sha256 "602ccca09653222d59959fd2fa2cfe1acb4506c2bdbe3ad1982d1cf8b23a4a28"
    "uk"
  end
  language "zh-TW" do
    sha256 "38e2eb4db1d2fb69d11fe0829adb57790e94528be0ce762f18611fa1f904a181"
    "zh-TW"
  end
  language "zh" do
    sha256 "441fda18c34fe32ab4d0e0b962ad9614c172cb82d7c83736665346be538b67db"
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
