cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.120-2"
  sha256 arm:          "10bd16ec369af3bb450300e68d4dfb50d640957415d3d0e10a09a6a04487f5b2",
         intel:        "49194fbf9d700162af96d73b222570c6918f5b2d58b861e1d420782be17ef142",
         arm64_linux:  "43b74a746869dd36ae1364a9dfb7f7466978cee593881575a8e35c7a8fdf6033",
         x86_64_linux: "32983738d80c22be6ab0c9490ec90c723afe8881808e2330c8c6e11dd62c9c40"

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
