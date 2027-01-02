cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.0-0-nightly-2027-01-02"
  sha256 arm:   "bab8e7825e2f4409e64ef26bc5688e8bed723e62ad507b7f2fcee90283ab84a1",
         intel: "e2f8265ebefed34e87f511f89ea6743d1bd41b1336e9fd72190197e967fb38cb"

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
