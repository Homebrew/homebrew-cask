cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-10"
  sha256 arm:          "018aa6709240943ab6d1f8cb24d1ea719fd26284e7ef73896babe2701d2de447",
         intel:        "76d7a34cf14e7d293b27659c2febdeba9517ba169b5f37f93db00d4adf118f32",
         arm64_linux:  "6167b07c9b5aebf06a24615be1e18ef2cfcf77a6c516ed7301e6fa009328ddce",
         x86_64_linux: "e28219ef18008a521627bb95be312495ebe08fdb5786976f7ee0744262b81bef"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "copilot-cli"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
