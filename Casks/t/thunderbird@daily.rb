cask "thunderbird@daily" do
  version "164.0a1,2026-12-24-10-31-22"

  language "cs" do
    sha256 "49e37f9de08803235f08d817d8698a405bee95bf4ddca4cfe97f207372400866"
    "cs"
  end
  language "de" do
    sha256 "834fbc3d4c50a41c7ae3805a9a17249b24d96cd761dee223c267c8fba201ed0e"
    "de"
  end
  language "en-GB" do
    sha256 "380457b9ad502956a2e8a06d651842ec2f635281e101be7b3f4b263988369096"
    "en-GB"
  end
  language "en", default: true do
    sha256 "0f2e7be494b18cd346952ba656d5a53a051c62c630b1ecff0e498cba0ec31ae5"
    "en-US"
  end
  language "fr" do
    sha256 "b30b3318dcaf0236b73c18911aa9d9cc1a2859a710c4fcf00d0d5b0289132374"
    "fr"
  end
  language "gl" do
    sha256 "77e2c1a2e34f3be87fdd2434cc8034f77b15a47e7c5725956ee8c0603af3052c"
    "gl"
  end
  language "it" do
    sha256 "4c8310013328d68efc35260433c544cbbe77cba764c3a8142748bb983e504753"
    "it"
  end
  language "ja" do
    sha256 "75bfd6b0905afcbaaeacd6442a82e9b91230e4edfd094011025262b1f63eaf74"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "eafa483e788675477816c4d9d55d34fbb02152552a45dcdca72078ba3799053b"
    "nl"
  end
  language "pl" do
    sha256 "674960e976fc223fbdb7af60f0f39a76bcf1a461fedd6e3960fd22fe74bbeae7"
    "pl"
  end
  language "pt" do
    sha256 "4303c9af0347323c5fcea69ecf3edf1967c93da10fb5a136e89f56769a4fa341"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "d52d4d015d8c8dd3d6a18f7dad9471a3f7a349e0c66d5b4bb9032e5a4d1ee995"
    "pt-BR"
  end
  language "ru" do
    sha256 "1608dfba879c17479cd7f97f4ae09c1c7afdfc00d0a1afbff5890a281b8ccc10"
    "ru"
  end
  language "uk" do
    sha256 "05303f70dcad376ce7ff21211272b619c4a5c348ab4f51a77a55eed92197d5ab"
    "uk"
  end
  language "zh-TW" do
    sha256 "6d7d348c4f4824c0aafa3bc899813ea1e43cd1867bb47e507e1217ec8f00a014"
    "zh-TW"
  end
  language "zh" do
    sha256 "46c07c8ead4ee5b2571943c35cd7fb39ee7462246f840327a5d69e36372f9024"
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
