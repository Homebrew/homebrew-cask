cask "firefox@beta" do
  version "163.0b5"

  language "cs" do
    sha256 "c510d7cfa6e18d794b746d7998c21fe65ec136284f15c9fd2285d682ab3d6ba3"
    "cs"
  end
  language "de" do
    sha256 "8153fb6ea507a79ca142134995790de8181a792f6a0b0dedc9ea52916877f33a"
    "de"
  end
  language "en-CA" do
    sha256 "5678ad87f3b24ff6909708fcf8dfc780852424312619bbcc9e6d79783d155908"
    "en-CA"
  end
  language "en-GB" do
    sha256 "99bbe3ddac91a24e68e8e0e38cd438b4f57e7f0c7657a29689585f04d66c1a8d"
    "en-GB"
  end
  language "en", default: true do
    sha256 "704645e354cbec157e5f5ea1aa33ffe9b6ddcdcc13689eaaedc85fb421aa2485"
    "en-US"
  end
  language "es-AR" do
    sha256 "37b3868fee542298b4bf63559db8e9664f92a5207cd0c718f98b65449694ec43"
    "es-AR"
  end
  language "es-CL" do
    sha256 "542a75ff4ca26d1fdf93f3083609cacfb4e9fd6d0f91ea89384a6f38a2048257"
    "es-CL"
  end
  language "es-ES" do
    sha256 "ae23e30e7886a10bfcc7d3ddc2868e271029e77f9e39f3a728a43ac61a4d6e50"
    "es-ES"
  end
  language "fi" do
    sha256 "fa1fe7e4b07e35475dff6f9a2442a1f63609b2c56d2820148de067b81ece0178"
    "fi"
  end
  language "fr" do
    sha256 "27f06d51898d53ccc7707f6d6bc64328c79ea48e7eb0b833bad8ef5a40b9ccbf"
    "fr"
  end
  language "gl" do
    sha256 "6601ccc3325931e4944bb26d49e7ad6475ebca3e5243f1cdbbae7c832911d3f0"
    "gl"
  end
  language "in" do
    sha256 "a3cd2e6bf88a5a83318ab047d6bebcb101a94ea27c8b03696ff94ce624bbd842"
    "hi-IN"
  end
  language "it" do
    sha256 "0c6cf16af04aabf8b0cbd1b83900741509a646fb45b4f38de1ec47d266ddf19d"
    "it"
  end
  language "ja" do
    sha256 "26c000b0b8014826c85e2eb1529c62153ee9f601ddf905721796466803a3b7c9"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "df55649c99538c549a4a69ef354ee096fb8424c23932ef6d5a360c6052961f66"
    "nl"
  end
  language "pl" do
    sha256 "001a3daeaf157658813b426307e51fe8265b2610ab3e0797298e72c0bee4017b"
    "pl"
  end
  language "pt-BR" do
    sha256 "d5d4f123a1e6401d7b5fdb9e3e6b815001e74fff7b3feae57cd2fd7c82d6b2ec"
    "pt-BR"
  end
  language "pt" do
    sha256 "dc3625d3b1048a2ae26039397ab370eae52888719cc2e7a6064c326954b8e4fc"
    "pt-PT"
  end
  language "ru" do
    sha256 "6ae691600997be843e746aadc79b023e8ed7b9571d85726f808d005648eb0bfd"
    "ru"
  end
  language "uk" do
    sha256 "00ea4108125d901618c5625e2d67aaffa7566a217d083cbd8ce4b5c4ce43af26"
    "uk"
  end
  language "zh-TW" do
    sha256 "f4d63e1c5ddd7e39adf90c6ee704ffa6bdad218662fb9520efbda619faf647cc"
    "zh-TW"
  end
  language "zh" do
    sha256 "bbbbff3eb816c2eb0b976ad04ebd15d19929fb56716f00324ad11f7c2003be3c"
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
