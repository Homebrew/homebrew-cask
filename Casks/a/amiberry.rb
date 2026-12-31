cask "amiberry" do
  version "8.6.2"
  sha256 "f8453caf6d92dc79ed4f7d796eeaa5bbd2ab65e0517463d4574ace0d4097e8ac"

  url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-macOS-universal.dmg"
  name "Amiberry"
  desc "Amiga emulator"
  homepage "https://amiberry.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Amiberry.app"

  zap trash: "~/Library/Application Support/Amiberry",
      rmdir: "~/Documents/Amiberry"
end
