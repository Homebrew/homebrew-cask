cask "thunderbird@daily" do
  version "164.0a1,2026-12-15-10-15-08"

  language "cs" do
    sha256 "ce0ee20320ab048d23bf04e536b6233530d1c63aa97e4d196b2a2413c2737269"
    "cs"
  end
  language "de" do
    sha256 "beda4ecef07d1659e5c791970264cd573a7f27697bcb571b7227900b2b8f4bcc"
    "de"
  end
  language "en-GB" do
    sha256 "ceb3a9b26b2b15865e35734984c401fa2f95f8e4bb73d707e26737a6e62c1cc6"
    "en-GB"
  end
  language "en", default: true do
    sha256 "35d237ebf3b307f4dd7bbec79eb90a0088d3b3f0005078d07dbccc1800194742"
    "en-US"
  end
  language "fr" do
    sha256 "d331b2343d68807505a3256d319d3902bd25877d9caf12ceefc3aa5d7a4a1893"
    "fr"
  end
  language "gl" do
    sha256 "f9a255141f43d79d945afe615fdb920e2f4b7be47cd107f896198857009b1426"
    "gl"
  end
  language "it" do
    sha256 "030960a635631855adbe813787cb18e2389f1833e96c353b844639c7304a2bc4"
    "it"
  end
  language "ja" do
    sha256 "0c300db09734057dfbb11754436dd2b7684e3dd6075045ebdc1ce36ff42931a4"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "724291b8d1b6737246d5f8777702a6d60124dc76659f073c71a910967a94da23"
    "nl"
  end
  language "pl" do
    sha256 "82897c8247ffb103b91eb84f4211e6d529a87e0ac7f5468334de47d0936c1a90"
    "pl"
  end
  language "pt" do
    sha256 "6fa802eb100712d99ffa4ec17d330b746e662660c4c4099b9cb1e74a381cb7b9"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "44c501742eb14b007e070b8a20b40f644310494ca03b63602fe1d34fbc9bffce"
    "pt-BR"
  end
  language "ru" do
    sha256 "27a9d6cb5de04dd581e13b4ac031a01ce50e55ce1c1821893ce43ed245b59050"
    "ru"
  end
  language "uk" do
    sha256 "c2b4670a4c5dc8754defefecf3131ea86673ba4936243eb7a517ee0a4928d1fa"
    "uk"
  end
  language "zh-TW" do
    sha256 "80173597ff6f98ae6e413d18f05ada5010219e0f10332acc69634935235697de"
    "zh-TW"
  end
  language "zh" do
    sha256 "2da41ad579292d31fcaafc451f4c2469205c8ce021aecde836cbfdfc2fcb5b61"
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
