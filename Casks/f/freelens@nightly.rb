cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.1-0-nightly-2026-12-22"
  sha256 arm:   "89871c064ffdea3213f293c3b27037936589877b26983017948f91ee5f49b200",
         intel: "c4fb2b35974408d155a364f600de49200b9558c88bbf3b07deee54896658c4d3"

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
