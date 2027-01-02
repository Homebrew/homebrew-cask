cask "firefox@nightly" do
  version "164.0a1,2027-01-01-21-39-45"

  language "ca" do
    sha256 "553a08c95b6efa058e7add90bc8729d59f30790885217dfb0033c64f919edb99"
    "ca"
  end
  language "cs" do
    sha256 "eec1f587ed6c187b92cdfb7149e1b2dc284097a9775363f350529237475e30c4"
    "cs"
  end
  language "de" do
    sha256 "a549c2af7675d476ccdae79fd12183e7c946511d8cf0fe7c6fe50df30411f968"
    "de"
  end
  language "en-CA" do
    sha256 "0fafebc9ecef0b2021397bdb7a86331d831b143abc794f4b651ea7fd5a9faad0"
    "en-CA"
  end
  language "en-GB" do
    sha256 "962b3a31c74ffc4917c8ad7f4a0a6e51d098416854a0ff59e57c62e25ab2c500"
    "en-GB"
  end
  language "en", default: true do
    sha256 "88265beca40c03b0004cdac422fa549b5aee8c27c26e72614281abc91f1c20d1"
    "en-US"
  end
  language "es" do
    sha256 "83a31022bfe05b3606386f33757c218313c5ba18c0965ec2bff21b5ddd59c09d"
    "es-ES"
  end
  language "fr" do
    sha256 "3f83754baee1533af92d924f7202c97e524d366d6d38c93327ef09d434578a98"
    "fr"
  end
  language "it" do
    sha256 "e6a9fe6f6bdf192721d77073a511a1e75f06488052c036a231ad00e1c8d49e16"
    "it"
  end
  language "ja" do
    sha256 "544de7c1e3aecae1e96053b07e867285029917c210b2e7af3a2d5f49294232d2"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "82f4bd48ced983090408c9bf900c1e7a0df98610dfd1623c9fa04b5b3a943f76"
    "ko"
  end
  language "nl" do
    sha256 "339ed69aede954ae0181c71ac601261e18b326f4b4c21b2a4f0fd67d06a46fbd"
    "nl"
  end
  language "pt-BR" do
    sha256 "3e690ec152f363bc3c4bbf13891f0d5b49a4b08a1caad3b77764fe602941269f"
    "pt-BR"
  end
  language "ru" do
    sha256 "a824fc697465d6fff4cfd23eae705d491a71875ce6d4ec13634e724404be367e"
    "ru"
  end
  language "uk" do
    sha256 "72bf336ce3829e5612692a1f8727c4ad02b29e724cc606178b83180657331e10"
    "uk"
  end
  language "zh-TW" do
    sha256 "9de847c2bbb97f8af5630348747396befc4f024a0a38182b37512f41781f0e0b"
    "zh-TW"
  end
  language "zh" do
    sha256 "fa36a90e39a1147bbce48bb336edd2a88cbb3a437b4c6007c58aac5d60548473"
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
