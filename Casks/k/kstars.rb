cask "kstars" do
  arch arm: "arm64", intel: "x86_64"

  version "3.8.6,11163"
  sha256 arm:   "719f425318eb0fe3bba0fb703a326a932ce9134173152bde66cd320eb9c2f4b3",
         intel: "5321a02a033926b8e60239320f06607e370f63ce21b0aacd764346ce828953c0"

  url "https://cdn.kde.org/ci-builds/education/kstars/stable-#{version.csv.first}/macos-#{arch}/kstars-stable-#{version.csv.first}-#{version.csv.second}-macos-clang-#{arch}.dmg"
  name "KStars"
  desc "Astronomy software"
  homepage "https://kstars.kde.org/"

  livecheck do
    url "https://kstars.kde.org/download/macos/"
    regex(/href=.*?kstars[._-]stable[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]macos[._-]clang[._-]#{arch}\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on macos: :ventura

  app "kstars.app"

  uninstall launchctl: "org.freedesktop.dbus-kstars",
            quit:      "org.kde.kstars"

  zap trash: [
    "~/Library/Application Support/kstars",
    "~/Library/Caches/kstars",
    "~/Library/Preferences/kstars",
    "~/Library/Preferences/kstarsrc",
  ]
end
