cask "firefox@nightly" do
  version "164.0a1,2026-12-16-21-47-02"

  language "ca" do
    sha256 "0fd2577af280098561b8f430a000b058665bacb50540ab81e677dd1c59afc35d"
    "ca"
  end
  language "cs" do
    sha256 "bd95fc7d9de17413e1bad9c30b598cdec171db1689e45a6bd874539f473b35fe"
    "cs"
  end
  language "de" do
    sha256 "1623d25e26d3cf023f8e3594487e9140e4533d06c51546e37eaeadbf9089da8a"
    "de"
  end
  language "en-CA" do
    sha256 "8406cccf1e40385d70c81a0912f41ee3ea53f7ad0ace08fde22b9b340aa923cf"
    "en-CA"
  end
  language "en-GB" do
    sha256 "5afa240464727b2dfa2154cfaac631fe7903661e1600866dccf3dfdbdbef1f3a"
    "en-GB"
  end
  language "en", default: true do
    sha256 "0f9b80321391cbbf040bc12d9a78024e8f197c1d21c588f2f24487ff47dabb30"
    "en-US"
  end
  language "es" do
    sha256 "2d7198371afea78657c3b63bffdaabbf7777654b443757086d48beba6c75d12a"
    "es-ES"
  end
  language "fr" do
    sha256 "f874eecb03a8799e9300703fa0510f0671cf6d0fbfbc1f62266764937d5ef135"
    "fr"
  end
  language "it" do
    sha256 "d1a56ce3cb16edc9281f65a66a4374d259230a8630560ffd98d371b8ca38140a"
    "it"
  end
  language "ja" do
    sha256 "0abaf5ead93340ef232647467eda732bbf0f69bf2ed8b40d5a6d34d094406383"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "a81230917e2935a5dcbc2142f69ba24981c4d4c22fa13d77299140975d2a3c25"
    "ko"
  end
  language "nl" do
    sha256 "cae8fa1568e782f3eea37044dc3c055870408750b2251729e2025e8a7a64b8c8"
    "nl"
  end
  language "pt-BR" do
    sha256 "eb99545e77479d6d4774b0eced8331c02db789bbbdca13907f4b17a2cff4aa6c"
    "pt-BR"
  end
  language "ru" do
    sha256 "74daef53479740d7983978d741f2e632bcd8ddd5e7945607c2fcfa3c13d88de6"
    "ru"
  end
  language "uk" do
    sha256 "33d572116d98607e7946311a5cebef7c4a26e63802e3146aefdcaa9d16434fde"
    "uk"
  end
  language "zh-TW" do
    sha256 "45f249fc28c30d3398f2bbba9e6e5d14a926eb2b5b7ec122e92583d66bd8bf46"
    "zh-TW"
  end
  language "zh" do
    sha256 "f58305a615ad57d7a9fb7142efdc7cf2a3d39ec82288bf2d4c523394547417a2"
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
