cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.0-0-nightly-2026-12-21"
  sha256 arm:   "39948dc277b946d7a0c59e59e63b0335990116271a08566ea0ee23fac2dd338f",
         intel: "e7d7d3939c9255e0a6f30a4adda14362ca49da14b4036189807eb9acf5050f71"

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
