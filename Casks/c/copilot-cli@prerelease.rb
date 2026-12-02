cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.120-1"
  sha256 arm:          "4d3e225d3c3909fdb8f83190ee903da7689e4128539cdfe4e1cdefbddd1603c6",
         intel:        "62b9d4a7e2d34e7befd2285bcb909cc85f5179d449e88d017d257f5c91349462",
         arm64_linux:  "12db15ba22e5017f70969269041d7faf5a50e93399dbb89d941bbf2f7a7bf40a",
         x86_64_linux: "67c2e89e14937bbe098564a80a344a169f6b98b61bad2d756d1aac2d031944df"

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
