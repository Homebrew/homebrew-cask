cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.0-0-nightly-2026-12-11"
  sha256 arm:   "71c1b5c7f83a796d1a21d4c2a2bada419d2e50415db25523d18c7f8feacc771b",
         intel: "83b92d52fd9b956f5d041700f167f8c4e392d62d9260e889c55561780ea5b84c"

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
