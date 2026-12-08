cask "firefox@beta" do
  version "163.0b1"

  language "cs" do
    sha256 "3880db9e399d741a5498529a4eb3f8db92c78db7f6da2ffb665ae3bb86444929"
    "cs"
  end
  language "de" do
    sha256 "3c9f9308592757f1d821dc84e69af42029aa9eb8ceb402f0bc22ab7bf1b2c207"
    "de"
  end
  language "en-CA" do
    sha256 "e306f82be69b3db5610312da1a6f8bc35ac134bc47ed784ccb5abf46c3522bf6"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e89d05c63ed46b8d2b18438c533f9a43ae3511020d48a6ddcf0c87d2426889e9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "67ec2aa23821dd8131bfe9ab7353b863844b61b690038173536fe7901117e53b"
    "en-US"
  end
  language "es-AR" do
    sha256 "70d8b1f81ea0022d709c2eb5ea6bba1a8477fadce54b704f4964fa5caf5fc008"
    "es-AR"
  end
  language "es-CL" do
    sha256 "6a54bb6dfb01dd0267fef08872b22c3db88357aa04beb126976ecdf11f55fb34"
    "es-CL"
  end
  language "es-ES" do
    sha256 "2d80899b01c7b13cf40b79497ded58d244355cbe0a01505bf43c5be5ce7aceee"
    "es-ES"
  end
  language "fi" do
    sha256 "44871210ea5b60f2cbb7f7803b8bddeb91d0528ac6c0c444ff875d1caf4fa61d"
    "fi"
  end
  language "fr" do
    sha256 "fcfeef331b7cdd76be7692ee89af7199bfd22088f964c98cf17f7bb2461b920d"
    "fr"
  end
  language "gl" do
    sha256 "15b50dbc7908a6b15da58e4f0517b1e90763cfaa2a0b332055e1c13584dd5305"
    "gl"
  end
  language "in" do
    sha256 "3cb455452a91229ae439f76c08ac3001c5dec6826cbec44d15598918c4e45194"
    "hi-IN"
  end
  language "it" do
    sha256 "c23bf6ae4056344f71a5ee4f0e7c0f97a9e928f380207c958fe2fb9dcb3efa9d"
    "it"
  end
  language "ja" do
    sha256 "a627393720f614fe484a14a8f90112397887332430a4e02f666d0c6fdc0f4734"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "3acdd1420cb3cd0bb9d065786658ad2d8249a26d2996799185be66c5b889cd66"
    "nl"
  end
  language "pl" do
    sha256 "4822abbed58b41d9dd9bed0f617de2a2c3c3a23becf51e37b23b87ba578e1323"
    "pl"
  end
  language "pt-BR" do
    sha256 "610a6879794afc8e30c416ad3f307be9bed796ee5daa4c1e25aff2d8829863d9"
    "pt-BR"
  end
  language "pt" do
    sha256 "43eac12ec2ac540250d1661218b81bd97791168205bc456437fa4ff07f866eeb"
    "pt-PT"
  end
  language "ru" do
    sha256 "88f2887cd0f294c4b76f7b9e0301afc1bbe6a4ce7db0dd89303f5ede87ef39d0"
    "ru"
  end
  language "uk" do
    sha256 "3ffe01427639abc6447441dec6e65a630cee1d1a6bee686ba24c0f4a644a4fe2"
    "uk"
  end
  language "zh-TW" do
    sha256 "f9312cf4769a493bb23772eaf36ce1f1616b6566e2729dce677f544c423f5762"
    "zh-TW"
  end
  language "zh" do
    sha256 "2553f9d1cd8e02ef639806242b1b968025270b34ca4835ad0f13656559ba1151"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Beta"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#beta"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["LATEST_FIREFOX_RELEASED_DEVEL_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "firefox",
    "firefox@esr",
  ]
  depends_on :macos

  app "Firefox.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.crashreporter",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.crashreporter.plist",
        "~/Library/Preferences/org.mozilla.firefox.plist",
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
