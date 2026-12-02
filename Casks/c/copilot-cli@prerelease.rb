cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.119-4"
  sha256 arm:          "eea1c6c59e55af37df8e18f31b99c7d7a43989e768a193e50e8e8bfbc15bdce6",
         intel:        "75f6413cf636ba32f00c898b0db872f8af121d87ce82f8e32f2ca701262d0895",
         arm64_linux:  "b6eec28204e0e3bcf0cd64393b9376de3153b1ada54049bf64299c5d5c2efbb6",
         x86_64_linux: "71a80ca8442ff19c3f973d6876b2be66f6f924baed68ae6611ff998df2ce3761"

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
