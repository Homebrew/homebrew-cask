cask "thunderbird@daily" do
  version "164.0a1,2026-12-10-10-30-08"

  language "cs" do
    sha256 "127e87c0461fbcfd4b1bdb495a2397d4419e39eeb0915777379e9bac4019eacb"
    "cs"
  end
  language "de" do
    sha256 "f835503e159e44e18f6fe1735b2ca383923ab281fd5b296dfe061031682f5bd0"
    "de"
  end
  language "en-GB" do
    sha256 "66082fc78c5877fd3f72b761e88612689d8d059d0712bd8a95a9836ad103b962"
    "en-GB"
  end
  language "en", default: true do
    sha256 "c2292fedcfdbc5a5c475c740c883c1d19a889e47a4755f951e26d6f555051812"
    "en-US"
  end
  language "fr" do
    sha256 "d1228da18e3f4f6b911845a9bb2412d8077731a7ca8933cc19525702c66fe71b"
    "fr"
  end
  language "gl" do
    sha256 "c4bc3e46d59fcb6f23eeb6e41352ee6b3541d6a453b3bfc08013cce32557e701"
    "gl"
  end
  language "it" do
    sha256 "cf0c3687f680bd4a24536bdb683fdc2ecac070a556cfa5d7447b3b0c17d4d820"
    "it"
  end
  language "ja" do
    sha256 "26c502e563db071d42e640fc5757decc82121dae7edbce17db275d8a8e7f01b3"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "5c9daaa5ca61fcfd34d621ab208343e31219a4893c805fd6055a1740e3db0922"
    "nl"
  end
  language "pl" do
    sha256 "3a451ee5f4f5dd695931e022cd9444fe15cb558d2d573ab5590d275c78804beb"
    "pl"
  end
  language "pt" do
    sha256 "7bfde9ebaad8436a50606ed15a067487959eb3ad306e37dd41e3eb1cbba82391"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "05e6f01d713ca40b5ca4f3e416d9f5fd531fcdc283a7ef7399a67ccf9a4c48cc"
    "pt-BR"
  end
  language "ru" do
    sha256 "a9012e1fee9519655f679f32db5fa89fd776ece35f06cf011fe33d38038704ff"
    "ru"
  end
  language "uk" do
    sha256 "a8659cfb1d267780d865eb974fa42300c99f063cac5ffb2c95ec679dbe0e215f"
    "uk"
  end
  language "zh-TW" do
    sha256 "58efcb255c401c44751a670b0b9963eb8120471203faa09b61de537eae875999"
    "zh-TW"
  end
  language "zh" do
    sha256 "bb874f332ec19335431add240f200d2e481c8f5b80e5842fcf56fa9d23821ce9"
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
