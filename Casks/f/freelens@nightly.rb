cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.0-0-nightly-2026-12-17"
  sha256 arm:   "34c2660177e744c073d7e187d448921d31f7d8cc057c1110ac1249a72dd6cce0",
         intel: "df480a5e0631f11a26633757b88432d3a93b1fb421245814f509e89cb1fa4327"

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
