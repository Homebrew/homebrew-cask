cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-12"
  sha256 arm:          "4e3a2bcbf55525165f17347257ad82f97475f3c1bd6e8b61c7847b60d8331eae",
         intel:        "5f4d46501895b9a6e2a32f8cce02208cd8c1ab69f960b1e5a8749842225bd941",
         arm64_linux:  "22f725dd26c2d9a8b7abe5027bf329349a410114ed32eb190831206f6cb08891",
         x86_64_linux: "0cd502a704e35fc842de36063931cfbd2fa4a25e14bc4201fdd2c6d9e4a69576"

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
