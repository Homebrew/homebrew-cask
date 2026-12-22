cask "mistral-vibe-app" do
  version "1.14.0"
  sha256 "f8cb025f11ff20b8b287456036d40ef69dd13542a30299bc655389fe4a0b425a"

  url "https://storage.googleapis.com/mistralai-ci-desktop-app/vibe-#{version}.dmg"
  name "Mistral Vibe"
  desc "AI chat and coding agent"
  homepage "https://mistral.ai/products/vibe/"

  livecheck do
    url "https://storage.googleapis.com/mistralai-ci-desktop-app/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Vibe.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.mistral.lechat.desktop.sfl*",
    "~/Library/Application Support/CrashReporter/Vibecoding.Api_*.plist",
    "~/Library/Preferences/ai.mistral.lechat.desktop.plist",
  ]
end
