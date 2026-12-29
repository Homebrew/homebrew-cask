cask "thunderbird@daily" do
  version "164.0a1,2026-12-29-10-54-48"

  language "cs" do
    sha256 "a91a7e71fac94542c792b68add69f43f3b172d9b98a887206443646543376892"
    "cs"
  end
  language "de" do
    sha256 "6a1516de1b3d96fa18f035a3fbda4d1cd0b52ee1b01f3d78d925b6dd498b999e"
    "de"
  end
  language "en-GB" do
    sha256 "36cf3464b1d53ea8eca64fdc9e0be271cab49a5186474f528571fe2d4f5f12aa"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8144ccbc5b85cca8f426ae990f5c1b258f55a8e06be865f36ab2e0187e3dbcdf"
    "en-US"
  end
  language "fr" do
    sha256 "0b0b5c3a6c87ef377db6cb3aba889ff1fb5aa30091009916a157cf1c5057bf27"
    "fr"
  end
  language "gl" do
    sha256 "934afbcb6d87d7e0ca491df872b4a1de4a46e5c64d87705a14b4de58afea632c"
    "gl"
  end
  language "it" do
    sha256 "4db9e630a9d0ccc74c129b7564e0fc629b1e3fb7b4009571c174f8cd0c9f6248"
    "it"
  end
  language "ja" do
    sha256 "d24e8dcdb81ed08cb6d9ce12e6ef5cabc7fc23118e5a1dc7010acc70c8fe1105"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "389102a04bd6507dc9eff11eff264e9e2dd770dc68f8e9fd2af725c6da66a79f"
    "nl"
  end
  language "pl" do
    sha256 "2f18c910601fbe7ee61e7c2eb0be56e185504f79198338fdce6c23a1793aa2fb"
    "pl"
  end
  language "pt" do
    sha256 "1697135b9bb28eaa4065b6b5407c5af0c2706b5e329ec01368ee1bd5b5bae62c"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "85bc521a11b7d65d4dc0f02224442868c0be90dbf044ba9556d55876c434ed7e"
    "pt-BR"
  end
  language "ru" do
    sha256 "9833f2df38db1ef6aa658d42b6651e90468d1db4293b494ed58200dfae10959d"
    "ru"
  end
  language "uk" do
    sha256 "61c013ee3571263c1ea345940b8c021bd88deba17328b666ae3c251186030a88"
    "uk"
  end
  language "zh-TW" do
    sha256 "f0b9648b804b6e071f24bb69e6eafbd3db5760c469a3519ed8de1b65a12a8a23"
    "zh-TW"
  end
  language "zh" do
    sha256 "65a38b21d2978106e6d6bd74589f6eb5194ff7b85b2555396b84b3fda5b3efdd"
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
