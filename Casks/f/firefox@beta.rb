cask "firefox@beta" do
  version "162.0b5"

  language "cs" do
    sha256 "303b1fa827aa3f11dc4e9305a9c695ba60c8a87874d1b7b5dc7adbac369e1bd5"
    "cs"
  end
  language "de" do
    sha256 "da7c09fae1f9448c0f3c8bf285bdfb2248e44b75160aa2decd2e5267f0f9f474"
    "de"
  end
  language "en-CA" do
    sha256 "08ed595050211af0bb9613877bb5b682e155175f5362aa0223ab22825cd966ec"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c0894224b53dbe432cd6ceaa23a5253559fddbc290cd284643fa968d11fbd107"
    "en-GB"
  end
  language "en", default: true do
    sha256 "ba3efcf5779e5df95774ac965f83ca1d2a08be4c920d546734ed64f2c1259a1d"
    "en-US"
  end
  language "es-AR" do
    sha256 "0f7e0273712910b3ce56a78ba84c8f2b37d54e3253ba187897198a04a15618e0"
    "es-AR"
  end
  language "es-CL" do
    sha256 "2ffd3409c34bef3c5167f66c4cc49a0a467d14ee426c8b9d7d5cc57260e033b7"
    "es-CL"
  end
  language "es-ES" do
    sha256 "8e1fd37863d94686d2d7d05368167079cdaf96a55ad579025333210343eb7c84"
    "es-ES"
  end
  language "fi" do
    sha256 "cf0386bb1ffb347323682e13dbbb0462accd5ef2c80300a54474ca03c43dd5ea"
    "fi"
  end
  language "fr" do
    sha256 "07902b29be23dce7de991b42cf541faa902c62d621bbf8d766a4a3e8465a033e"
    "fr"
  end
  language "gl" do
    sha256 "09a59ad5af7f108125137e54f3d527195c411f33e5618015216b6bbd924de8a0"
    "gl"
  end
  language "in" do
    sha256 "0718b15e87618efa4ba23d2a70e2b556cb1a2b29b34f4b3b104ad5bba9be68fe"
    "hi-IN"
  end
  language "it" do
    sha256 "7494894cddc7d3d3ee49ca179ba431c4652cea380bc1a1b87ec3e7e6355651c8"
    "it"
  end
  language "ja" do
    sha256 "2a18c46e51826d07caac6819ce8a024074376f0ff6ba162125b3454d8a77b8b6"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "47a2671f6ae0d666aa7d32618aedf6472e70378995bd19cdb3d9a8ecac05bb6b"
    "nl"
  end
  language "pl" do
    sha256 "c1d2503af8fab868ba6d4d865a047bc3a0104769d4b659103f97519687672e04"
    "pl"
  end
  language "pt-BR" do
    sha256 "bd773da0ff0b8d4bdf19cb0cd53e46fdae0c65218f8da96e7bbc1e92fe4d67da"
    "pt-BR"
  end
  language "pt" do
    sha256 "1783eda04fc34913c014f24d9efccc0170c8b24b256b20bdc51f56519043f377"
    "pt-PT"
  end
  language "ru" do
    sha256 "dffa37dc9bbf7a8c08047a30a8d2271f6ce8008f2985878c007c51f4344ce43b"
    "ru"
  end
  language "uk" do
    sha256 "1061891f7dbaf879d8a363a7ccd8fdca690fadb528c0f79c8b1a76ff24e05562"
    "uk"
  end
  language "zh-TW" do
    sha256 "1f236b3f613c68114c54d0c8ce1b3fee5daafda7f625b1730189cd4c44438fc8"
    "zh-TW"
  end
  language "zh" do
    sha256 "fcb50fef9bb8356f83ea3620457e67e89524a0acff16361fc1c2a83a4a98a696"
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
