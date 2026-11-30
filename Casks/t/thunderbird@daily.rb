cask "thunderbird@daily" do
  version "163.0a1,2026-11-30-10-29-50"

  language "cs" do
    sha256 "183c85247637169beb62493f28989b34e83142821a30352dbfa8815fac356f68"
    "cs"
  end
  language "de" do
    sha256 "9cf872bb7df55a7cc508889e6b1fe190babc637aad4cc292eded7bd82b135d26"
    "de"
  end
  language "en-GB" do
    sha256 "c90a15974df794ed08f4e0fc7f324955c72b85f02898871bc01abbdb0727c099"
    "en-GB"
  end
  language "en", default: true do
    sha256 "f4baf7caf0af6075acda1aaad612fb3ea433e90f2cdea041a4d86348298e39dc"
    "en-US"
  end
  language "fr" do
    sha256 "1c7da8bb3873fe291fa04d38166e10e22d1dcb9446c09e8a44ccfbb0580a8af9"
    "fr"
  end
  language "gl" do
    sha256 "8c62dd02023ae7b87cdc478a854b918f01b8cc5bf1122ec3770626143821195d"
    "gl"
  end
  language "it" do
    sha256 "1c2bbe300c2e82b564d14efa2cd8a8a4bea74b9d418e0c756f8a88ec02bd1309"
    "it"
  end
  language "ja" do
    sha256 "7b10e889d90878da6f772895f309c54040d5e3b7ce6cefe25f3aa5e31cf585e4"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "2228a5398f2b3632a1027ce10b7c62ce3de1a40f41885e89579317c33be0677f"
    "nl"
  end
  language "pl" do
    sha256 "73ac286a239fff8c2ca40540a21bfa17c97f4d38bdf998d319d2f3df791fe293"
    "pl"
  end
  language "pt" do
    sha256 "75fc8cfe21603a14498a4ccddb2dd0700d577727c26b1f3e66f71ca01e84eb21"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "b41c9fe01d413f6c21b5f9e399b2ae09530ce8ad4d4fc0e4b24e1d59ed03798c"
    "pt-BR"
  end
  language "ru" do
    sha256 "7a7839c2fc21444cd9b93c8f739d6dc84bee2f1166eab9e070a9eb97ba7fe2f4"
    "ru"
  end
  language "uk" do
    sha256 "82bcb7f94885fd1ebcc2c4b926d3b50e5926b86084f73b51c8b07e3288d22490"
    "uk"
  end
  language "zh-TW" do
    sha256 "d5e5b75b6034d531cc7d3a7e349285b8e82f9e66eead2aa4b09507fb091d5df3"
    "zh-TW"
  end
  language "zh" do
    sha256 "f01abcf2f2820b72d1b6e39bc3d39811f705f72fe9e4fe9df0a264fb214d79c0"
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
