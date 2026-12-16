cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.128-1"
  sha256 arm:          "cdf561c11d9234de6bae6a6ebe06d6216004b726b07a8b7933589dbe519d0154",
         intel:        "048ce2fb8a1e9e8f1019571f8c1c7aba1cad6e1475916c5246748ac86093022a",
         arm64_linux:  "dd96bbc69486749f93fc620ee353d57dda8912d5879dc9f88cc16248120ca4da",
         x86_64_linux: "936466737b4a6b78ff0bc5bafe405643abfb1e741989bad40ab5718a4bb708e4"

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
