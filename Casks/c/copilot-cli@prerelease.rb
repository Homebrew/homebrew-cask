cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.129-3"
  sha256 arm:          "4f1bcfb619945a08d99188a1a0f8c36bd5f5d8d1b16c5c59257da3010e605146",
         intel:        "3f64b0f782f6a4a4fac99dd2409aa92313b251572a59e5fb6ceb0281f7b6a358",
         arm64_linux:  "14f5a89d9c58567332a9dca1764d58bc13b9b682f267fec30d6995dbf22e473e",
         x86_64_linux: "49a06e523b92ccd354104b5a45286ea6df925978a5e4c0a97360e18726209e20"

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
