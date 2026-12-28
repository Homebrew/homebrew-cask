cask "thunderbird@daily" do
  version "164.0a1,2026-12-28-10-32-02"

  language "cs" do
    sha256 "0c04495b70d7a534afc394d287854df363faaec3f0f02c6451984077f25f0188"
    "cs"
  end
  language "de" do
    sha256 "8a57b8c71597facb02f966f97232d93e8975a756f609785846d750f234188d17"
    "de"
  end
  language "en-GB" do
    sha256 "873270f590ad0c9860f7047cd08548589aa93f264ce288ad18a43849de402dc7"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7c4c09eb1ca480a630a6e5efb4f868583ed9b89158bb39cf3ee5cbcae5ba6bee"
    "en-US"
  end
  language "fr" do
    sha256 "a7022424a252d6072f9b0fafe8bd00726439dbf8daa4fe890d496bf989d0ef52"
    "fr"
  end
  language "gl" do
    sha256 "aec4b945a9a3a62c0e46f5efcabe083bf2a2be6c4733c18b1a8e5779766f11d0"
    "gl"
  end
  language "it" do
    sha256 "369c2241fee7be7026647f8df541caa7f24d3c71a3ae28d8bdb35f30f8b70e70"
    "it"
  end
  language "ja" do
    sha256 "fd618bf239554883facbd2b7a0f6159f6ad5423dbae9fea4b9d139d623831c81"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "4ecb842a51f37db1c13a51bdc4331c547793cbee953b47fe8c7200c8c7849156"
    "nl"
  end
  language "pl" do
    sha256 "63e646d5f212de620fd7b030ea90f8ac150e8001fdf570a3cc4d2ff8dd21fbef"
    "pl"
  end
  language "pt" do
    sha256 "7ddf441234db728b99539559a4a023db014f62bccd44baa01f347c7c44ce5387"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "c04f95cb4af6e0cd23fa33bd9ce1b32ed24cf3de1b1a1ab5ad370f64edb1dd19"
    "pt-BR"
  end
  language "ru" do
    sha256 "7b0c7c6cfa6c4c2fd62700993d4c7d44d8f51af0316e35c65b84e93129347dcf"
    "ru"
  end
  language "uk" do
    sha256 "e770f5301c18d09b629ebfc57acfd4ccac4d86486f367850739ce9c3e4bea570"
    "uk"
  end
  language "zh-TW" do
    sha256 "abc15039af994616c6336a1478656309d141624c575ffb23dcdd2237f1d5a8a7"
    "zh-TW"
  end
  language "zh" do
    sha256 "6f51e212f9246631461f61bd53e3d439930549fea00adaa3af524df7da3320bd"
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
