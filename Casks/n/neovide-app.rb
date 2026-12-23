cask "neovide-app" do
  arch arm: "aarch64", intel: "x86_64"
  filename = on_system_conditional macos: "Neovide-#{arch}-apple-darwin.dmg",
                                   linux: "neovide.AppImage"

  version "0.17.7"
  sha256 arm:          "58c48de2d87d2ee396ee119d11b14e29259d9395cd609128613ce3fc2191be84",
         intel:        "10a2b79461e3f28fa8deffbfa11c9eb5a001c7843921f516156eb6364945f0a4",
         x86_64_linux: "a880059e974c0d87c43efb50ef250f9b51d6802067d3a614ad29af89370a7b07"

  on_macos do
    depends_on macos: :monterey

    app "Neovide.app"
    binary "#{appdir}/Neovide.app/Contents/MacOS/neovide"

    zap trash: [
      "~/Library/Application Support/neovide",
      "~/Library/Saved Application State/com.neovide.neovide.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "neovide.AppImage", target: "Neovide.AppImage"
    binary "neovide.AppImage", target: "neovide"

    zap trash: "~/.local/share/neovide"
  end

  url "https://github.com/neovide/neovide/releases/download/#{version}/#{filename}"
  name "Neovide"
  desc "Neovim Client"
  homepage "https://github.com/neovide/neovide"

  depends_on formula: "neovim"
end
