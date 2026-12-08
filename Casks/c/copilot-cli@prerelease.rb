cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.123-2"
  sha256 arm:          "d093825aea29b6b834c09b457e7e0d1e98f906704b6c169acdd94a73cfd7849c",
         intel:        "85ba4f9c563e706b4c40c5cee5f80b782cdd34f4075b0a3bfe23f3ce912ad081",
         arm64_linux:  "72a860508129d07f75de674f614f5888bfbc8dba6475acae803a2bb5c5bf4f09",
         x86_64_linux: "98dd7c5062b22777b947dca1d726f4c7fd4b22c7bd6d11858cf51ffbe1dd4658"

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
