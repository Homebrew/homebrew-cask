cask "sourcegit" do
  arch arm: "arm64", intel: "x64"

  version "2026.25"
  sha256 arm:   "173224fe1fc60c5c3cb983b987dd38d2a191779107bbb6f5ba7417d8b9cb5fd9",
         intel: "a8ae23df355cc25acd732882fe21e5c5a42b3c8bed8f8fd93da3014848523ee6"

  url "https://github.com/ybeapps/homebrew-sourcegit/releases/download/v#{version}-signed/SourceGit-v#{version}-#{arch}-signed.dmg"
  name "SourceGit"
  desc "Git GUI client"
  homepage "https://github.com/sourcegit-scm/sourcegit"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on :macos

  app "SourceGit.app"
  binary "#{appdir}/SourceGit.app/Contents/MacOS/SourceGit", target: "sourcegit"

  zap trash: [
    "~/Library/Application Support/SourceGit",
    "~/Library/Saved Application State/com.sourcegit.app.savedState",
  ]
end
