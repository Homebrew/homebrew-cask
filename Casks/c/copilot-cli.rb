cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.125"
  sha256 arm:          "9a516ad3f782ee68bc9e18d6b85e87ac4253c53cbf2e87154a9da750563b3c1b",
         intel:        "6680db6edddf0af302ba8358ff0cd810db1fae9e07c301ca889ebb2c7733343a",
         arm64_linux:  "8d5dd92fcebe4c68a49683710bd212fc156a791efdf2087cb07c901bc2385781",
         x86_64_linux: "46e3bfbc9d783da4c7013a49cd99528a3f02aa5496ba4e7bfce6397d3f2740e5"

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
