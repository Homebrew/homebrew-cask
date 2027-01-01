cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.0-0-nightly-2027-01-01"
  sha256 arm:   "a7d0ffb4ebad1ff4a9b66ddc6f9533ef24d26fb43a7a5a6c6847d836500c9dc0",
         intel: "3ca212f6766b7f990aa69a859491d11350b6668cb844553b0e43b214e2cd6c23"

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
