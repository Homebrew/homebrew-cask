cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.124-1"
  sha256 arm:          "66c93bfef4180c1d976f2f0f52a082822e39e5e6ca30ce4f681536c5263e876f",
         intel:        "53fe12f54e753de3065ec67fc1ab7093845624615731a62cf7f7d68756eecc77",
         arm64_linux:  "f9ff88ace7f9ada3dd8807b7fc1aa09ce8cd72764c9d5ab18fbecf4faeeae2aa",
         x86_64_linux: "1481fd0f81ec49bb38b79094c53562c3a09db7cfcd6b98f5d612bd2386ddcb61"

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
