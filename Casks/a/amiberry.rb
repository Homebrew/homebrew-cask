cask "amiberry" do
  version "8.6.0"
  sha256 "fea13dca34b3a323ea65fee3caa37ad4cd7ac040f38f95686d43aabb6392de6f"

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
