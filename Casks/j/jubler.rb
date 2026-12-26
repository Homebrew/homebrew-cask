cask "jubler" do
  arch arm: "arm64", intel: "x86_64"

  version "11.0.0"
  sha256 arm:   "025f45d126333ba8dc9ebb5a241dcea2fe7643b6ca1a9f4a435527e868aa4112",
         intel: "83099980933e33bc278b9517e2094db88f229f585fd65e8d7d6067b71c641c7f"

  on_arm do
    depends_on macos: :ventura
  end
  on_intel do
    depends_on macos: :monterey
  end

  url "https://github.com/teras/Jubler/releases/download/v#{version}/Jubler-#{version}-#{arch}.dmg"
  name "Jubler"
  desc "Subtitle editor"
  homepage "https://www.jubler.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Jubler.app"

  zap trash: [
    "~/Library/Application Support/Jubler",
    "~/Library/Caches/Jubler",
    "~/Library/Logs/Jubler.log",
    "~/Library/Preferences/com.panayotis.jubler.config",
    "~/Library/Preferences/com.panayotis.jubler.config.old",
    "~/Library/Preferences/com.panayotis.jubler.plist",
  ]
end
