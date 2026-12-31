cask "thunderbird@daily" do
  version "164.0a1,2026-12-30-10-44-35"

  language "cs" do
    sha256 "abbe12baea6dac5e2b5be19d0a77ec7fba0215faf0a12154f8d23003fba786f1"
    "cs"
  end
  language "de" do
    sha256 "b6db0a23892c3d5d230af71f808519489ed271787367f691cb63b84c3a86e0fd"
    "de"
  end
  language "en-GB" do
    sha256 "96548739f6c78f00c3631afbf37840e54ffeae5f9643f26b6c1eb79ebbebae89"
    "en-GB"
  end
  language "en", default: true do
    sha256 "116b087d85ac0de695591c5bac3cb41cafa46978de51cffeb84c947b56ee2967"
    "en-US"
  end
  language "fr" do
    sha256 "c793be1f88ca9fc807c4a7a74eaf35eaf973522433a018da79e90dd94ccdc93f"
    "fr"
  end
  language "gl" do
    sha256 "1e105efc810448d7eeca85152d2adff0c686628e13d009c475bf7407526a7859"
    "gl"
  end
  language "it" do
    sha256 "e8efb52a1d7aa74c49a47d7a046c8d851d3acba300eec0a576b12daa44c0f865"
    "it"
  end
  language "ja" do
    sha256 "b298e1a500ebe235446ebce69912408d4a50c8d5b6b723667aaa9d0082113261"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "2a50cd59b8046238763d752f974d57ed3b35dee5958261f086beb8166fe08970"
    "nl"
  end
  language "pl" do
    sha256 "86c22558e9088b59383f06703ec46f368a3443919e90b11d75db48a32b96d13d"
    "pl"
  end
  language "pt" do
    sha256 "91d81140d9203136c89bc5bf199b93d52d90f90eb268ffba72a0d341f7d207b5"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "9868bd2e5db5fe22387fb91f3e7a9009f7cd242532ab3536ac73025376501f7b"
    "pt-BR"
  end
  language "ru" do
    sha256 "e87c01a206c3655097868c814d06182efe7c6c2b77276d9701cb719f193d6105"
    "ru"
  end
  language "uk" do
    sha256 "21da95085764dbce43b56cf6f1ea582659d59dee25a1e807e40c27f887a7b0ce"
    "uk"
  end
  language "zh-TW" do
    sha256 "3ffcdd13d218aa6c81ce6332cfb56bf28969adf431ade7ba45c02217d3a2801e"
    "zh-TW"
  end
  language "zh" do
    sha256 "d57ea07d151962ebeb6fd70ec7afead5ff977333146b3d2a2b36893970bcab0d"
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
