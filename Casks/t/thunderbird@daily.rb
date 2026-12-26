cask "thunderbird@daily" do
  version "164.0a1,2026-12-25-22-52-29"

  language "cs" do
    sha256 "845e49178b3ffd7210fb6512963ab1955f532aa0d59f5ac418bd1d997fca542f"
    "cs"
  end
  language "de" do
    sha256 "ad923450f092d205f33bf1f8b40e140e00d067cc1bdfa01b6d9553f3c1d4d87f"
    "de"
  end
  language "en-GB" do
    sha256 "969996fbfa76ce3905e4b20cf19b3021945f2329fc82f3da9b32a1289c6e0618"
    "en-GB"
  end
  language "en", default: true do
    sha256 "39f17fe2d4f8d0a8c1ff92625a60f092e2adcb4bb2049eabdb2ddfb36cd2652a"
    "en-US"
  end
  language "fr" do
    sha256 "4627b6c3bdbebf0ca54d46cdb57dbdf836b71fd97c4f1f71115a13a256126ba3"
    "fr"
  end
  language "gl" do
    sha256 "07a01d0c5ef41ccfbfe64a2b07cc823ce040fbbbd2233b84865f174bbc8b9cb4"
    "gl"
  end
  language "it" do
    sha256 "ac7db282ae7dbf5313a20b1b9357f1dd619ac63459e99cda53ae65f339b6bf92"
    "it"
  end
  language "ja" do
    sha256 "ee870900026b4d98bfbafdb44be47ca47136ff7e9f9beada0fd0690cb11b9430"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "5e4a83f00bb3a9168a1c71a8cd97d5fa4b93a16f93ab98f058a10ec7e7eeee19"
    "nl"
  end
  language "pl" do
    sha256 "773c5a7694666f52d861deff93fb32a749f35463e605fa3a2d0666842664c307"
    "pl"
  end
  language "pt" do
    sha256 "c20afc9ad66896a41a29b65f549db8b01aeb288d9d76b4d42c057c55af38a56d"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "500fd924340c4159b7920d86cd30ee6dddd2778a6b1679d45a56d6a243bec2de"
    "pt-BR"
  end
  language "ru" do
    sha256 "24b3894b0a73fcb5e0ac402f3a6339994c8cc8b36a7290cafea50ba250a49b20"
    "ru"
  end
  language "uk" do
    sha256 "5ecf99ba251e1b2794ab0c124929f0c589366a4249b54a043efbd9c764484b23"
    "uk"
  end
  language "zh-TW" do
    sha256 "dedc5f3707ea9f16751b7bf173a477a99445ca550106c805513bb8930db3a94d"
    "zh-TW"
  end
  language "zh" do
    sha256 "f33c4866bdb4e3f9956c628aec95dd59966c1c5272fc60e5f51ce5069459c15e"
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
