cask "firefox@nightly" do
  version "164.0a1,2026-12-10-10-12-07"

  language "ca" do
    sha256 "98048020c45024de990fc4cd0430acf2e110d3b394908252d2dda8cf287c43de"
    "ca"
  end
  language "cs" do
    sha256 "c414c7de692588a1e908e61d48fd66892aa15a554cc92b2bc6dc7ecfc5695eb5"
    "cs"
  end
  language "de" do
    sha256 "6dd485d495008f9a49c9e0bc5a2be220d607aa484c3187b0107c2ec1cb2ccd53"
    "de"
  end
  language "en-CA" do
    sha256 "c689a5ace7f7cb08b0eedfaf07c234f3b573fae285f2e556a7429c3227ce5fcb"
    "en-CA"
  end
  language "en-GB" do
    sha256 "3f33f00450bb645c22e79a4b8ca08bab6cbc75d20a97a65f0fd322f1f7c1fb8b"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7f1545b62348990c728f42cf0463eff829b5ee72db2576e27ee2adbcec8815f5"
    "en-US"
  end
  language "es" do
    sha256 "d22d27ed538d03496f8c38bf085833b3fa20f3e938b014cf7d9e880a5e03a47b"
    "es-ES"
  end
  language "fr" do
    sha256 "3479c8db9e6f2f11b7450a49e56640c8dc8c71120b6e790b838fb55808ffc872"
    "fr"
  end
  language "it" do
    sha256 "2ed37a8fea5c87fb4865872dc29d5bfb3a46f693c2380864bbb727b0a5b83e9c"
    "it"
  end
  language "ja" do
    sha256 "ecffbe372c3d141019eb076c6b3a8cd7e81783a529fafe70173addec1f316786"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "79545302830e8577f615ff295a6c65cba63e289a63b96ace01654431db8d8303"
    "ko"
  end
  language "nl" do
    sha256 "b9b8c710dd7db99cedc38e2b5bc5e1db4e40fcc1c5d52bb8ab347e4aaaa22e42"
    "nl"
  end
  language "pt-BR" do
    sha256 "68ff3a3ec72e35c292f6b045c39aa32fd903f42253d82e11826d67a3108eeb85"
    "pt-BR"
  end
  language "ru" do
    sha256 "d118f374532f980a9800636ccbbea47a264c003b36db6a299653d4501e4955f2"
    "ru"
  end
  language "uk" do
    sha256 "374a21a72d4e0a463d86c30fc9c58aada1b96c61881e244eecffd0ff7112172f"
    "uk"
  end
  language "zh-TW" do
    sha256 "40988d172bc9ec3b9e1f6de4f658c19076e975e307a3980afb4868bd702a9f67"
    "zh-TW"
  end
  language "zh" do
    sha256 "b87d9e2426f0ed715a773ed01b17cf0134fe0f9a1b5c2738a3ed6c9988b98538"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/firefox/nightly/#{year}/#{month}/#{version.csv.second}-mozilla-central#{locale_suffix}/firefox-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Firefox Nightly"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#nightly"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/firefox}i)
    strategy :json do |json, regex|
      version = json["FIREFOX_NIGHTLY"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/firefox/nightly/latest-mozilla-central/firefox-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Nightly.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.nightly.plist",
        "~/Library/Saved Application State/org.mozilla.firefox.savedState",
        "~/Library/WebKit/org.mozilla.firefox",
      ],
      rmdir: [
        "~/Library/Application Support/Mozilla", #  May also contain non-Firefox data
        "~/Library/Caches/Mozilla",
        "~/Library/Caches/Mozilla/updates",
        "~/Library/Caches/Mozilla/updates/Applications",
      ]
end
