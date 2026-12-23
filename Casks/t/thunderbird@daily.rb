cask "thunderbird@daily" do
  version "164.0a1,2026-12-23-10-51-33"

  language "cs" do
    sha256 "e6efb0b712888696a715cc31623580e5c09cc214e2a5b93885da9b2412ecc4d7"
    "cs"
  end
  language "de" do
    sha256 "bee528e79a63375f14dc473d5ead109c40a2d10b16bc762724ac280a75ccebf1"
    "de"
  end
  language "en-GB" do
    sha256 "1757d4a32e72c69de3ddf6dc474bc58a88a37930e096b5a89b94f70c534db03f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "9ff7a6b6ff4f5639b5c6d979b322c7d3ac568e73c82caf2bb29d803f4e523b37"
    "en-US"
  end
  language "fr" do
    sha256 "bf1c69872898f455f7058dddd3d7d53b089cf977aa7baa490098bd540f5974c8"
    "fr"
  end
  language "gl" do
    sha256 "9304dbc1baa95b7c4b4f49301608351052fee61e00537fcc400034054d7f60a4"
    "gl"
  end
  language "it" do
    sha256 "ee805f652cdf73e8fc6c2a07def36af58b025bd3e79aec775cff89a9218d7282"
    "it"
  end
  language "ja" do
    sha256 "3b39c8535bebb26d3e569ee1d37d81426df3067d12b8587cab870d8d521b0790"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "abeb32e184c6f5836b3a94210d1d8517a922b5a22b682be79015f0f6b643f8b1"
    "nl"
  end
  language "pl" do
    sha256 "99d50c39d790a7a57d6bf46265d3e5bd3f9b80d952e72273c555494b375df457"
    "pl"
  end
  language "pt" do
    sha256 "cb0df881a8ecc99a83fa5945dcd43949967aef4718401b3afbfb975a1122c0ee"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "f7de8a8af7c9f814f642c0dd00dc048cac646a0558b986d2b952e8d978a9d915"
    "pt-BR"
  end
  language "ru" do
    sha256 "f0f72f5611c224ceef997fbc97b43cce7d7f9337251c2ad50001f104af030cac"
    "ru"
  end
  language "uk" do
    sha256 "4a5ee3b23af510c8a6a5e9559a38180c2c34e72b3963d540529daeeb92852cd8"
    "uk"
  end
  language "zh-TW" do
    sha256 "023033657582b87f2f506603d846e2d7ddf33f7e3f08998eb466133fb7383e11"
    "zh-TW"
  end
  language "zh" do
    sha256 "95d4ed812d0c3af954093ed46a5d19f178f8c63b1e9ae008772c900ed1f6ae18"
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
