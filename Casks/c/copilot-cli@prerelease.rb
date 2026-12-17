cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.129-2"
  sha256 arm:          "f6dbde3705972e077cebd2a6d76306f512dcafdd9e0af1eb3fb8c4fbac9b1e9c",
         intel:        "0f2ee8a5cee5206f218450853c30ab668c59173e72eba2c2e5b81d471c6760bf",
         arm64_linux:  "a480bc1b25b1923238853d78fa76f513c86ea4f169426f1fb310d1781c6d95de",
         x86_64_linux: "0447172bc841d8ee5e5ea189b74377d0bf1f42d05be38102b2ade60f3494492d"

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
