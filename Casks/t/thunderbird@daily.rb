cask "thunderbird@daily" do
  version "164.0a1,2026-12-25-10-41-31"

  language "cs" do
    sha256 "9fc335d470146cebe3111f8c93be62601d670b2889d93346d243a7a993c55399"
    "cs"
  end
  language "de" do
    sha256 "23dcbca8a5508a1cd806dafe6de56467d9aae1ae6ba554bd0f3c4f5cb5f93cf7"
    "de"
  end
  language "en-GB" do
    sha256 "1e5d4da67ec63ce2cd64998c5cff580b841911dde4993ca4ba8a6589a7ed5dbd"
    "en-GB"
  end
  language "en", default: true do
    sha256 "da1b66924a0e8306a442234da2a0376cd7c4c8a3e7d62b461586908895f9393d"
    "en-US"
  end
  language "fr" do
    sha256 "50d07821f7cbfde9fce7bd9e6e97ab30ed0046b9fbe62a7b2ec1869f15697614"
    "fr"
  end
  language "gl" do
    sha256 "5610712a1ebd19281f5f2d7fdc0f684f23fb0e070e1c03e8ce6d55bb817df14b"
    "gl"
  end
  language "it" do
    sha256 "7611ba807ad01815af1f7b65bec4daf2d93c54a206088ae9718c8053425b01e6"
    "it"
  end
  language "ja" do
    sha256 "b13dbf44ae154120bc038a2b6669fccb33c603e185892f17d7b355d15ef3ed1a"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "5416cf1b5f169a943cc366991b4291bbf6e80e48df435199cb71f07bd05af43a"
    "nl"
  end
  language "pl" do
    sha256 "e42189eceef3b8347967517d571d2271cc3822ce0abba614f80c275fb1f13244"
    "pl"
  end
  language "pt" do
    sha256 "04f58e78014672402b3be8484b4c4ce0756fcf239797f0be1ceb9d50c8a89a7a"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "050fbabbf609bc5ba8864f96e7568fb5d2d577979fd4459fd677a28d195bd98c"
    "pt-BR"
  end
  language "ru" do
    sha256 "d8cbf9f31858328a5110e6d693208b66caf5f7a09c9709bdf9cb70e200ba3990"
    "ru"
  end
  language "uk" do
    sha256 "963a434914b5ebac65eb07c98c4e25eddda8d70fd743ad9792709570ca4a2eef"
    "uk"
  end
  language "zh-TW" do
    sha256 "3a1c230d1ae52c30b845c6229d733ed3968bac2ec930f8ce7b3fa94d3764990e"
    "zh-TW"
  end
  language "zh" do
    sha256 "b644fa92e8b62031bea50975a03c180e8a17f7181b088d417944563388bca604"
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
