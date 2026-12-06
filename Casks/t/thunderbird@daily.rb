cask "thunderbird@daily" do
  version "164.0a1,2026-12-06-09-44-59"

  language "cs" do
    sha256 "1f3d754d5959f2a4705e6e3fd97cd7e0db4619af8c59f3c7169b96462369c433"
    "cs"
  end
  language "de" do
    sha256 "1ca87349051206ad4493c9deedb26ad433e17bd59401436b9e27786338daa868"
    "de"
  end
  language "en-GB" do
    sha256 "8972a5efa53acef521d457c52baa409179902d52748c88e8195ff03705c01c47"
    "en-GB"
  end
  language "en", default: true do
    sha256 "492a84471ab924663d70f20c3b37abd8789785c8af1ad089587a80d464ed68c9"
    "en-US"
  end
  language "fr" do
    sha256 "92f70539b145c52f7ef371c9e4db002af2bf95d7c52b8f7f7e61c2b225d81922"
    "fr"
  end
  language "gl" do
    sha256 "00ccf69c9cb567d4f4880b4cd0b7237e1039daf625771e15b677fa99c61172c8"
    "gl"
  end
  language "it" do
    sha256 "3a27d70b747c617771296070007f78ac7e38faafc8941d033c64017d93b0bfe9"
    "it"
  end
  language "ja" do
    sha256 "d4931b5a7450aa3028b0bba31eff0ecec0413e3df680c1e6b3113f38fb4ef470"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "40f078f0bde9b23f69762517cbe0262aba7183e0726a1b08ecbc4aa09122de3c"
    "nl"
  end
  language "pl" do
    sha256 "cdeb1e177d8bfdac0d844e163cfe118002f9ac144b9c3afc4d3d72f217f694e5"
    "pl"
  end
  language "pt" do
    sha256 "99505daf3cadc8169a03c451563ce49bf291552ed24946f5a66311683ab11d7c"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "16a91d957bd0db1e3065134316822e0777460ab978ab67b52c368ee49b63f11e"
    "pt-BR"
  end
  language "ru" do
    sha256 "ae6d37c4b38dd7e7f112803f8bcba87d995d733ac0e72cacdde6ab04ac08e70c"
    "ru"
  end
  language "uk" do
    sha256 "f61bffd2f8970596ec2f5c74152013dbb18d8a1b945ba2d97ed407b074d2f020"
    "uk"
  end
  language "zh-TW" do
    sha256 "6291145180d4e3266ccb86dd00c3ee499c292d2265490e38de8213cf88e6f3ea"
    "zh-TW"
  end
  language "zh" do
    sha256 "cd29369e5db41281db526d0a8fd40dcaf820b8219f708ceedaa572453898a22d"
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
