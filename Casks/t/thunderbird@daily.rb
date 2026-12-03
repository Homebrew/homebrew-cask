cask "thunderbird@daily" do
  version "164.0a1,2026-12-03-18-56-05"

  language "cs" do
    sha256 "1b2e7cb3bd0ac034660945ad62e7abd4b9df65a6fd40f07aa83304b3cabba53f"
    "cs"
  end
  language "de" do
    sha256 "4b3c30a0740a56ad718f6f2f7803b3e8052f8fd3371221b43b913a6a9cbff0ae"
    "de"
  end
  language "en-GB" do
    sha256 "f2aa4ae516de5023fc2528683c579418a7299c4d17bc236b95ad31067aefed2f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d8eee2057f4a79161a51f676d434a59c3bad2824780e53e77fa4255c1046bb2c"
    "en-US"
  end
  language "fr" do
    sha256 "e279b0de6ba06fa5f78917d30cdcc39d245cf8c151a45cc6b479be3b47e84bae"
    "fr"
  end
  language "gl" do
    sha256 "7adb4a9c2f3722d840dcf3af9598d6797677bbc0f5621e0187b68cd792c7ab80"
    "gl"
  end
  language "it" do
    sha256 "e6f5c8ab2d1f0dc4e6d25c53ced3f7014d885224add7768ccc92a0738bbf2b33"
    "it"
  end
  language "ja" do
    sha256 "1320a0c68e4bdfa363de54e79a90c7b9cd2ffc4fc8dd7b6b2cb9e111f22949a0"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "466a5c2d4ae6262ea072b03afedb1e2cc356d9c4777518b27e73a32472457e89"
    "nl"
  end
  language "pl" do
    sha256 "f92f925604c305e4355460657f71511e674b1c9dfa46236370119d586d6e1f84"
    "pl"
  end
  language "pt" do
    sha256 "ce355558676b41759910a9af518e6c1678a7680642e501d012744a900bd3b299"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "60f0f66e288a2f1548516009830471ef0684cb3c835c3cff57db86e7b3a579ab"
    "pt-BR"
  end
  language "ru" do
    sha256 "af713acdfba40a2f369643f8559688ec24ea790893026a591d7faa014519a3e3"
    "ru"
  end
  language "uk" do
    sha256 "24ff65fbb721960e2ea3e74e7e2c8505ba10b6798a12c420c7f7e1eaba3c8ba0"
    "uk"
  end
  language "zh-TW" do
    sha256 "0b71d439737ac5cf4e93d6196c6b74e93f4c07e53565e6d9cd9fc3009e204892"
    "zh-TW"
  end
  language "zh" do
    sha256 "0807c36a349d1a5ec18e4cfdfabdae45d9732883133a7faeb3355cf847de702f"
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
