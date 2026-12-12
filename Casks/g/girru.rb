cask "girru" do
  arch arm: "arm64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "ac9f0d58803c0062f42a6469feae7409c478d79ea4cbd70c293e2e5e799860ba",
         intel: "74c6d8378289d471e284ba3162ad2961ca8feaf130680cc04b6fc492b46ac255"

  url "https://github.com/Dpro-at/Girru/releases/download/v#{version}/Girru-#{version}-mac-#{arch}.zip"
  name "Girru"
  desc "AI desktop assistant for local or remote language models"
  homepage "https://girru.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Girru.app"

  zap trash: [
    "~/Library/Application Support/Dpro",
    "~/Library/Preferences/app.dpro.desktop.plist",
    "~/Library/Saved Application State/app.dpro.desktop.savedState",
  ]
end
