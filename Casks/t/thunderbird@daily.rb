cask "thunderbird@daily" do
  version "164.0a1,2026-12-14-10-58-12"

  language "cs" do
    sha256 "06ec21c864f7d18606e5243b0396bbc147896fd6dadb2ae3c17f8e1d63e82870"
    "cs"
  end
  language "de" do
    sha256 "8baa083d0a3d299cedf4ac82795dc1447396653f16b8dd04e97b387f9dbf50b1"
    "de"
  end
  language "en-GB" do
    sha256 "33fafad54f7b11e8541c3fa9c817cf1656e5d4d1f47432f8c403433df9fedb19"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d0e54ed6722ca7b0e9d45617e83c5032c635e4c2f2fdbc993636fd0d5b617ffc"
    "en-US"
  end
  language "fr" do
    sha256 "c6cce7700b0c381421c7a124251392cb20b73f75fc0ff1ecb9b8f860c719e627"
    "fr"
  end
  language "gl" do
    sha256 "ea2794db11c091a9f62c243828d070f33f51424e3f48bff54e743ccb6bae24c4"
    "gl"
  end
  language "it" do
    sha256 "fca69683a220053bca146a760d395d82171d956eabf9a4cdffde8ea2e410fdb7"
    "it"
  end
  language "ja" do
    sha256 "005d6243e76f77dcbfcff5a182cd2cab1ca5cb574f4f9129e9607170c0da9828"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "9aba0a9e7219edd739e7fc25a4c3f46b02e0aa3958c4eb0ef24c83b1db99ca13"
    "nl"
  end
  language "pl" do
    sha256 "5aafa5ec5dc7aa2d1697e17ab1eb94b59271cce548a4215fd032b45accd9c367"
    "pl"
  end
  language "pt" do
    sha256 "7556f2a0b4473f5da4ffe19001b194b8bed682113a1fd43af3f0efe7d0da7832"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "0d7e470716877a30b687b15fe1713f626d92fb6a3d527cddd125bdb74f3df589"
    "pt-BR"
  end
  language "ru" do
    sha256 "026a1890d73223cb97a401575b4fd3a99357b7caa61fc468fb38838971d8c0b5"
    "ru"
  end
  language "uk" do
    sha256 "a905d5fe9052066eec44cddc987795cbe35a65f87f5c99a6b7e7552a4489648c"
    "uk"
  end
  language "zh-TW" do
    sha256 "a4728fd607e24426780ca6351fe0a2cc0f79ba2684cb2b998b8b7f75f5437c09"
    "zh-TW"
  end
  language "zh" do
    sha256 "5c2d39670395f785f3a00a6dd70b86940030c595aaf61735924197daceb7b564"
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
