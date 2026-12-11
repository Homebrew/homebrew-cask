cask "geph" do
  version "5.9.4"
  sha256 "7322cfaa4bf2216df652bb132638e00e07d5134dc18b569c479beed74094332e"

  url "https://dl.geph.io/geph-releases/macos-stable/#{version}/geph-macos.pkg"
  name "Geph"
  desc "Modular Internet censorship circumvention system"
  homepage "https://geph.io/en"

  livecheck do
    url :homepage
    regex(%r{href=.*?v?(\d+(?:\.\d+)+)/geph[._-]macos\.pkg}i)
  end

  depends_on :macos

  pkg "geph-macos.pkg"

  uninstall launchctl: "io.geph.manager",
            pkgutil:   "io.geph.GephGui"

  zap trash: [
    "/Library/Application Support/geph",
    "/Library/LaunchDaemons/io.geph.manager.plist",
    "~/Library/Application Support/gephgui#{version.major}",
    "~/Library/Preferences/io.geph.geph-electron.plist",
  ]
end
