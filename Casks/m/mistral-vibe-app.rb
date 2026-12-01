cask "mistral-vibe-app" do
  version "1.7.0"
  sha256 "58c3015d334743c777825395f8e432563641987eab8a41efe749867718023019"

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
