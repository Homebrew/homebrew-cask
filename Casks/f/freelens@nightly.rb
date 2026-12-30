cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.0-0-nightly-2026-12-30"
  sha256 arm:   "db4c8b18428b63768608bdf6606b5b9e989c1bdbe45522f800a904ed03810c1d",
         intel: "599c1db66ff31ca0ddbbe5779909d1bf0fde342a7f3d638eda3402b7659ce9e7"

  url "https://github.com/freelensapp/freelens-nightly-builds/releases/download/v#{version}/Freelens-#{version}-macos-#{arch}.dmg"
  name "Freelens"
  desc "Kubernetes IDE"
  homepage "https://freelens.app/"

  conflicts_with cask: "freelens"
  depends_on macos: :ventura

  app "Freelens.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.freelens.freelens.sfl*",
        "~/Library/Application Support/Freelens",
        "~/Library/Logs/Freelens",
        "~/Library/Preferences/app.freelens.Freelens.plist",
        "~/Library/Saved Application State/app.freelens.Freelens.savedState",
      ],
      rmdir: "~/.freelens"
end
