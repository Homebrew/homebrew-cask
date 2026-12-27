cask "amiberry" do
  version "8.6.1"
  sha256 "cc6765185fcb31c8ef10bfbbfc19f268b61132480a4e62afab7affcfa2ae2d76"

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
