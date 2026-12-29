cask "egron" do
  version "1.9.2"
  sha256 "66b6060c24f4b123e578d88523d565eac1a7f07fe3f4939e52435692b42800c2"

  url "https://github.com/Azzurriii/egron/releases/download/v#{version}/Egron-#{version}.dmg"
  name "Egron"
  desc "Firewall and network monitor"
  homepage "https://getegron.com/"

  auto_updates true
  depends_on macos: :sequoia

  app "Egron.app"
  binary "#{appdir}/Egron.app/Contents/MacOS/egron"
  manpage "#{appdir}/Egron.app/Contents/Resources/egron.1"
  zsh_completion "#{appdir}/Egron.app/Contents/Resources/_egron"

  uninstall quit:   "io.egron.app",
            signal: ["TERM", "io.egron.app"]

  zap delete: "/Library/Application Support/io.egron.app.filter",
      trash:  [
        "~/Library/Application Support/Egron",
        "~/Library/Caches/io.egron.app",
        "~/Library/Caches/io.egron.app.sparkle",
        "~/Library/HTTPStorages/io.egron.app",
        "~/Library/HTTPStorages/io.egron.app.binarycookies",
        "~/Library/Preferences/io.egron.app.plist",
      ]

  caveats <<~EOS
    Before running `brew uninstall`, choose Egron > Uninstall Egron... in the app
    to remove its network filter extension.
  EOS
end
