cask "glide" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.19"
  sha256 arm:   "8b4e2c052bba12283f5b6be16be855a57a1591db467a98b428c12a076cceeda4",
         intel: "5349174682c7ed2bdbc6a087075ccb93195c65b031dce7568fcc830d138a84f3"

  url "https://github.com/glide-wm/glide/releases/download/v#{version}/Glide_#{version}_#{arch}.dmg"
  name "Glide"
  desc "Tiling window manager with tree layouts"
  homepage "https://glidewm.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "glide-browser"
  depends_on :macos

  app "Glide.app"
  binary "#{appdir}/Glide.app/Contents/MacOS/glide"

  uninstall quit:       "org.glidewm.glide",
            login_item: "Glide"

  zap trash: [
        "~/.glide/layout.ron",
        "~/Library/Logs/Glide",
        "~/Library/Saved Application State/org.glidewm.glide.savedState",
      ],
      rmdir: "~/.glide"
end
