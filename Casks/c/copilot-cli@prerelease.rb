cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.125-3"
  sha256 arm:          "6b1e11820e6d3a79eac377201a0db6cd5370765a9a010e94a9d7306c9000d1bf",
         intel:        "7f5a60b4adddf714c83c8bfb3ad965c995d78dd17e964c649a6c7da2f667a96b",
         arm64_linux:  "e6d0db6592f6906ece9eb3e4de2610bfbf219decbffcf3d1021b03c2c9cc7eab",
         x86_64_linux: "03c8b228f5d7ea67877a16f704ccd383252ff6332bc0d4b74808e94f74d0d613"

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
