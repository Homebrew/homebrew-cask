cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.121"
  sha256 arm:          "3f11e22c5a5e6d47e094d2ae472f3883885a2932736d85932bba26728af2d381",
         intel:        "1c8dd441e59f312461cdcb4b3ec1dece36eb705a766212d0ce9270445ff6f6c7",
         arm64_linux:  "26644de7527063a2d422bd9aa32c6c48f9f5d2df27f1eac9921eab8929c7d383",
         x86_64_linux: "27a269d41bd5436a1cca1f8763cedc957c52e5cf185999374a9f679114a0f267"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  conflicts_with cask: "copilot-cli@prerelease"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
