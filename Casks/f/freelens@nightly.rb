cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.0-0-nightly-2026-12-15"
  sha256 arm:   "d997f988b0fe9f017c23a26a75a04677e37c53430fac11dcc8f62a82813f46b8",
         intel: "1e91eae6b9451340c02e7fe3bedce4f4e87e0c3f6e4720080f714cd4b77cf32a"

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
