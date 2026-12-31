cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.0-0-nightly-2026-12-31"
  sha256 arm:   "e54fc1ca1fbb0322abc428520f12605b41bc340d1dba67f3d825f6e43250c479",
         intel: "c088fa22203eb4ac0d86bea975760d7bbf651369f133b6d853710e564e074109"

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
