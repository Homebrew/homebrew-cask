cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-20"
  sha256 arm:          "0b11e6da5440145897c32e47cccd0a6bfa0f303c84aaf0d9af267bfb1f769556",
         intel:        "0ee6b6f4cd0f426833d529a1e3de05e150ef398effbbcaae96c69ad52b0a32a1",
         arm64_linux:  "79d2fa7669b7a608a5b1d2ae6091472866e53dd88de2fa969e40f8b7dee41b53",
         x86_64_linux: "d25c4eba6ec1a9c18a46300ca853b51fc7400b651383d8519973f6e29e248493"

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
