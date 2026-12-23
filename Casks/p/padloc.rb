cask "padloc" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.4.0"
  sha256 arm:   "37e2625877b1b5c159a7eaf66a5a2d3b80832aa67f65a80adee1f5b4f0709777",
         intel: "fbf7b4a3b59285ac6de0c4703236b0964955e37f7597cb2742375eb7431156d0"

  url "https://github.com/padloc/padloc/releases/download/v#{version}/padloc_#{version}_macos_tauri_#{arch}.dmg"
  name "Padloc"
  desc "Modern password manager"
  homepage "https://padloc.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Padloc.app"

  uninstall quit: "app.padloc"

  zap trash: [
    "~/Library/Application Support/Caches/padloc-updater",
    "~/Library/Application Support/Padloc",
    "~/Library/Caches/app.padloc",
    "~/Library/WebKit/app.padloc",
  ]
end
