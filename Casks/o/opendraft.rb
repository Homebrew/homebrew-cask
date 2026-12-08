cask "opendraft" do
  arch arm: "aarch64", intel: "x64"

  version "2.18.0"
  sha256 arm:   "e07b53fa78510993358119f0e676d28be73a86de5141bc5e4561736aa241bf0a",
         intel: "5b680a0ace5e84fd539f6065bbed333615987554b715bad929dd85e301387db9"

  url "https://github.com/Proteus-Technologies-Private-Limited/OpenDraft/releases/download/v#{version}/OpenDraft_#{version}_#{arch}.dmg"
  name "OpenDraft"
  desc "Screenwriting software"
  homepage "https://open-draft.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "OpenDraft.app"

  zap trash: [
    "~/Library/Application Support/com.proteus.opendraft",
    "~/Library/Caches/com.proteus.opendraft",
    "~/Library/Preferences/com.proteus.opendraft.plist",
    "~/Library/Saved Application State/com.proteus.opendraft.savedState",
    "~/Library/WebKit/com.proteus.opendraft",
  ]
end
