cask "dulus" do
  arch arm: "arm64", intel: "x86_64"

  version "7.0.9"
  sha256 arm:   "18c95bb266471a6c8103f9d8e0d2193bd3deff52c402bf9c0e56b43eac5a0cd6",
         intel: "9eb563ab2bb58c60b19aebd4509577949eb72cfb53626d87e5e1e3669996eaeb"

  url "https://github.com/Dulus-Ai/dulus-updates/releases/download/v#{version}/Dulus-#{version}-macos-#{arch}.dmg"
  name "Dulus"
  desc "AI coding agent desktop app"
  homepage "https://dulus.ai/"

  auto_updates true
  depends_on :macos

  app "Dulus.app"

  zap trash: [
    "~/Library/Application Support/ai.dulus.desktop",
    "~/Library/Caches/ai.dulus.desktop",
    "~/Library/Preferences/ai.dulus.desktop.plist",
    "~/Library/Saved Application State/ai.dulus.desktop.savedState",
  ]
end
