cask "firefox@nightly" do
  version "164.0a1,2026-12-28-21-48-03"

  language "ca" do
    sha256 "e993eeae806a3a7e682969a50f100dc9468e00cdc129089bc3fb15cd45682254"
    "ca"
  end
  language "cs" do
    sha256 "045194481f0f6d01731107cc58facfbf56f5e7b83d3c72a430e317e4817b3c62"
    "cs"
  end
  language "de" do
    sha256 "8391c85818ada5fcdfcd7cbfe9ae4569eab09ab7663035c97e6d9731e23be545"
    "de"
  end
  language "en-CA" do
    sha256 "bd3d10ae7b9c6a0d376c8ac63fcf90e1343d9d3afbe74b8dcfa8441dbcacdb8e"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c49355bc88a9815cbedd4b6da5ea8ee4f7f100a6aaab51f4fc673f55fe1d92d2"
    "en-GB"
  end
  language "en", default: true do
    sha256 "56d9f713fb7625572e8cce0f393207b68babdd05fcec683a527c0d0a75baddcf"
    "en-US"
  end
  language "es" do
    sha256 "c24bdf832a21039964ab4795e7d79ed10a2a504b0445ff16bd1b6f2ec5aef931"
    "es-ES"
  end
  language "fr" do
    sha256 "61dd203e5455177ae9a0f03998dcf99a9e7fda09c54db4ec7c7b83c185040b7f"
    "fr"
  end
  language "it" do
    sha256 "95c262bec752830f06215a8ac470fb01be7e0ad424d6d98ce1d0798b8a0a0ccd"
    "it"
  end
  language "ja" do
    sha256 "0e3fa8be151a7d2ce7ec0f56ccdbe0da01249f78c14595015ddae288d67ca427"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "2e4987900f2482d8e818846ef267323f4b9341937241ca3f8dd04fbcd0eead1b"
    "ko"
  end
  language "nl" do
    sha256 "f842f605fd562765a2c0aee4cbfe6f704be944043515c1ac804412037377de49"
    "nl"
  end
  language "pt-BR" do
    sha256 "68c76e85fe6ea53db3f4ac6aa590adc68d8fd5483943d3b0d30d1563a3da2cbb"
    "pt-BR"
  end
  language "ru" do
    sha256 "b30236b1394b28a3ed489bfdbe3d8ef10a3dfdffc40cb78ac114fb097271ee1e"
    "ru"
  end
  language "uk" do
    sha256 "f2cc9c99760a9984c9aa2bf0117889acbe351b0653ef5311de3629a1e40db747"
    "uk"
  end
  language "zh-TW" do
    sha256 "6873d413ef80ccfb8aedeaaad4db93346850f73b60eef944b309dee589b31f98"
    "zh-TW"
  end
  language "zh" do
    sha256 "b80cb15a4acd46512c350430db3de68974fb3e93ab6b46460b023b2d6a6ddafb"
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
