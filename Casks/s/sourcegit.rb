cask "sourcegit" do
  arch arm: "arm64", intel: "x64"

  version "2026.26"
  sha256 arm:   "d3b829cc25637ebd542df9b98461577516d835e6ed065a0e3a3af479d7e626b0",
         intel: "d5020a823a862dfa28ec23b6777169f93df317df21a925f47a45be8559418807"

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
