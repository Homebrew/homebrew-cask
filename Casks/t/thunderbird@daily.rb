cask "thunderbird@daily" do
  version "163.0a1,2026-12-02-11-00-18"

  language "cs" do
    sha256 "42cb1e4aceb4a5918c3c0b576863b101209a12f8b4e8e84b83eba88c6d89e6f2"
    "cs"
  end
  language "de" do
    sha256 "03535a51290e460eeaf608f5869fa439dc2616c37aae969b8664e1fa1b7b577a"
    "de"
  end
  language "en-GB" do
    sha256 "ec38c300f2208a945798cbc6f3e5b9c8370fc2efc82707419d8c1be1449b8f49"
    "en-GB"
  end
  language "en", default: true do
    sha256 "6f8bbc4c90898246e36f3f523e2ab119c045537567e9dc120f1029c4654f1de2"
    "en-US"
  end
  language "fr" do
    sha256 "0194968b590f8dfb7464b3e6a89116ba023c6645da35a80415db2fc00a720341"
    "fr"
  end
  language "gl" do
    sha256 "55a3fd2b0c0abbda2d930d23f5d3210781f233ad7f694fafa18ce74bfd1ac318"
    "gl"
  end
  language "it" do
    sha256 "dd5cad4346ff900235b29476382ee2260281d67219f22a3407b3afa65e0d2cbc"
    "it"
  end
  language "ja" do
    sha256 "0f4a4d3d1ea85f9fb2ce97d84d77f5bbddca41f3f6ccb80030f5fd2434f74587"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "b1ea50ecc284b23e498d87f88485c8365d4870db280fb79d2f84a6d1e5512ee3"
    "nl"
  end
  language "pl" do
    sha256 "2cacadb9d73c134d1abccae554606705c9ff3f9a929e16b96c946314579f30f9"
    "pl"
  end
  language "pt" do
    sha256 "c10c90254d6609c3577008a908fb633afe8ed63c467179b7806729bb186edef8"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "73d21624e74e5eae3d187142a55a1cce8ff3f82f118dce55db6d262690145cd7"
    "pt-BR"
  end
  language "ru" do
    sha256 "fcc5c806e152ed865e9f8d0547a7cea9c3fee7fa1e44869bdb6e73421d699933"
    "ru"
  end
  language "uk" do
    sha256 "34c1865bdcf1954e2fa2134cf0f4f928233af9e84fe75392f1b07a10aba69110"
    "uk"
  end
  language "zh-TW" do
    sha256 "9ed01489878bbd7cd80517f075826552d6d6bd072bc8c6160bc6ef107917ae5d"
    "zh-TW"
  end
  language "zh" do
    sha256 "58d7d4393cf636bb25f5cd6805f663c96cccc069b31623732131da14cc44d514"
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
