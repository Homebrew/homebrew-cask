cask "firefox@nightly" do
  version "164.0a1,2026-12-17-21-51-34"

  language "ca" do
    sha256 "72497045fc0e28988fc46c16296c8356da9ea01d4cbf1d5effa914c11da12f4f"
    "ca"
  end
  language "cs" do
    sha256 "2961eb4ef48473531f5256f7f963c9717e9b0122d6bbaab7197fe1885fad2c62"
    "cs"
  end
  language "de" do
    sha256 "c61f89b3188198b5d4a4bddfb41fd40538dedb73bb3d8a304146bcdf7f7a6ed2"
    "de"
  end
  language "en-CA" do
    sha256 "5757419e55a4f471b4c9a031449ecf5ac157c653ae9d4b4665083a4b6d393610"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c17b97e68f72e749f6fbc37fa9144315fa9fed833d9f2dcbefdd7677380f98ff"
    "en-GB"
  end
  language "en", default: true do
    sha256 "bcb01c5ff1fd3431b08576d6ab678f851f3f8c10d4f41508bcd1178bf9db45c7"
    "en-US"
  end
  language "es" do
    sha256 "5043dc24939ac4c20d39ac18c1a20baab7c1214da42fd6c2be240611db5e3695"
    "es-ES"
  end
  language "fr" do
    sha256 "9316b9f249e3f7d72ce88a3328aba596c6095f8c83a017b41991ff3833442422"
    "fr"
  end
  language "it" do
    sha256 "fe50a50d154a0d2627c1e8db4a05449bbb87c2d3e52d42789e5550a4a734e3f9"
    "it"
  end
  language "ja" do
    sha256 "f8b94e09a9722e455bfda018097430e5d8fb1ef7ae4f67ad7449b87d9dc4720c"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "882ce09953b7e66c765c220950ba322698a37600e4634bc88c17a17c44af136c"
    "ko"
  end
  language "nl" do
    sha256 "5c7949cfc110332dd30e1104ab9ba517173107384c88b174830b1abaea29afc3"
    "nl"
  end
  language "pt-BR" do
    sha256 "409b1348fda14dbc092f38b53cdcccad762d326f0b66f1f5ef70fea8a2f164c8"
    "pt-BR"
  end
  language "ru" do
    sha256 "3a468e6f0607da7dd2846e41d883a2163846932a039caa158dd26e85e9662f17"
    "ru"
  end
  language "uk" do
    sha256 "3f697b990882c2f56e6d5e028c17fbc1e466dd01c5efac13834bdfec065f7a1f"
    "uk"
  end
  language "zh-TW" do
    sha256 "43c4b9d3ab9bd2aa4602e00102a16d6b26832224beec39ef5f8e1ac776b15304"
    "zh-TW"
  end
  language "zh" do
    sha256 "6fc09fe04e66faa18ab3197729fc9b6efbd5595e842a5cb6007211ddb21d0c66"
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
