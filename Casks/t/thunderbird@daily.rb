cask "thunderbird@daily" do
  version "164.0a1,2026-12-12-10-56-01"

  language "cs" do
    sha256 "24b50702bd19210dba46edce206d5a12d0cc314925c91517f33e87590ef50635"
    "cs"
  end
  language "de" do
    sha256 "54bc8c333fc0ceb5618b67fbf49b5531c67a731c4f2140dd3c965d27b6f6cae1"
    "de"
  end
  language "en-GB" do
    sha256 "3e8cf2389254077e9ac09dbc3277039b8743a949e3dc5b49ae332609580a8558"
    "en-GB"
  end
  language "en", default: true do
    sha256 "fd55ee5407e8043a16a024aef67afcddf7212cfa43c33f1261be6bc7f51a0a28"
    "en-US"
  end
  language "fr" do
    sha256 "bb971b80dc6c80c11fd07367411c4517206d8841ebb12c650934cb2affbc22b3"
    "fr"
  end
  language "gl" do
    sha256 "9e149bd4bcde82c8d4afaa6140f98a40eb4ed07b40d7db07ede755034056736d"
    "gl"
  end
  language "it" do
    sha256 "5f6e48d919a123f497eb817ee8a0c0d3e0e7432d7f7f23e1c9e85edb4a396fc8"
    "it"
  end
  language "ja" do
    sha256 "a6b4a01f6047b38ed50ab3c59e3d449ca6bb230586949d38f4da6f394393e6f8"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "f9793769258db5e330f0a4db4d9a3fc005438cbbc7aab0d13f2a139aae4cf0d3"
    "nl"
  end
  language "pl" do
    sha256 "7075d3ecdf7337f4d41ab26eecfcf33eba19bbf67f6a257ac00bb10206eecec6"
    "pl"
  end
  language "pt" do
    sha256 "49def7579d79ec12e0b5a63eb40eac8c10a649d7f6d34df9cddc3d4c87ce1322"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "ad26b90cee6555bce7d7e09c37ea5fcfd4bad85a7d5c65c76408d88f9566cc5b"
    "pt-BR"
  end
  language "ru" do
    sha256 "ad78e545ab22073d636fdfdac1e727bd7e57a639c23d0cc393fed8bf90ba8b50"
    "ru"
  end
  language "uk" do
    sha256 "10058458c18ad148b17a197c27f038aaeba5e410369fa1de36cbfc2c6529ef60"
    "uk"
  end
  language "zh-TW" do
    sha256 "5a7c050412a50394b37b32f922e21e16c5dad6b9cbd500c398cc94b62ad242a8"
    "zh-TW"
  end
  language "zh" do
    sha256 "819c09bfcd3268d325888e38365c25534b4ec8c462e90f060dbbb3ee2316b9c9"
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
