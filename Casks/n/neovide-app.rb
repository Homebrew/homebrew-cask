cask "neovide-app" do
  arch arm: "aarch64", intel: "x86_64"
  filename = on_system_conditional macos: "Neovide-#{arch}-apple-darwin.dmg",
                                   linux: "neovide.AppImage"

  version "0.17.6"
  sha256 arm:          "b751fc05c4a6953e37dfd2c20da35bd14b966686665afd7366bcf143c346b768",
         intel:        "5fb4a3eb239eba69f09939ce01dfbd4bbbae02d89382df47cf86e94d5ff3cc96",
         x86_64_linux: "8e6efbe243a356cbcc3e92353895aacf081502e8399497de68a5e7cb3124adb0"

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
