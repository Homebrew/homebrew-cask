cask "firefox@nightly" do
  version "164.0a1,2026-12-23-09-36-33"

  language "ca" do
    sha256 "e3edc8a6c7fa49c00b7e90b0bd853ec871b8e9ccf21b0e717d7bb9d44ea0d5e5"
    "ca"
  end
  language "cs" do
    sha256 "37608d1981d6b067c2d78c71d63612995a5897e0656d470c81ab5092fe394b65"
    "cs"
  end
  language "de" do
    sha256 "2781c71bb050999af0b5f8ba0f4ee9af74ecaa906f9dc654382f725efd9f968e"
    "de"
  end
  language "en-CA" do
    sha256 "92576371bdd1be4793da360519a93ada7a6769ad12f8ecc3b782de9949fcd88c"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e92d6272b7b5582a20947798cfa0200e1024ad679ca57942060ad695f7e2f366"
    "en-GB"
  end
  language "en", default: true do
    sha256 "aad050ab4ac3b7ce8eafec5e7024ec05bfbbd804afa13190f778cb458579755f"
    "en-US"
  end
  language "es" do
    sha256 "16aa86cb82562973f802ebc5eb9138b0bbbe755060ed4cf3469773578a0e5085"
    "es-ES"
  end
  language "fr" do
    sha256 "15c2aad5713e6fb5b623c9343645b43e46112f63201fd4605421be381e9f5ae0"
    "fr"
  end
  language "it" do
    sha256 "08cd8700855634791810944a87b683d87478983c24155192f813b36bf79e4707"
    "it"
  end
  language "ja" do
    sha256 "607a276a3f496ddc48b4f7e0b554ae882d1fd0ba2cc5cb0862eb83b8f15ebf01"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "0c531bd4c5035715f807e03bc3de1da46806b80b8dae247b797a8698ff2243a4"
    "ko"
  end
  language "nl" do
    sha256 "fd8acdb498cfca78ad1fdf4c7da30113a83661e9601ade50fca8787d7a3ca913"
    "nl"
  end
  language "pt-BR" do
    sha256 "998b3a8f1d574dfed41a16fecebae6e5d816e84c56a57b2fb01adae74e3744b0"
    "pt-BR"
  end
  language "ru" do
    sha256 "adfa8a355efb50b5fa0922e0d86b5ccef1376270931656ed728474d8d0d39694"
    "ru"
  end
  language "uk" do
    sha256 "ae8762da2242b81b04d31816b51df154a4376402ea5fe770716869e4e1ac0ca5"
    "uk"
  end
  language "zh-TW" do
    sha256 "183ccb75541148084582ee93b0c35e54d4e34dfbf611cb01b72d38603f2f0faf"
    "zh-TW"
  end
  language "zh" do
    sha256 "ec50a73c03be6b9269b3a1023078a7059022e20f542bf5e42bb3c9698548ebb2"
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
