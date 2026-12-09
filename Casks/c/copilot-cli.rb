cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.124"
  sha256 arm:          "4c2c9310593fda360a13328899e93df4b275eae15149aefcd0a3dbf95ba6a949",
         intel:        "f580e0f9bfacb781ba358776d14e3c5846b75dd2bf74363d394a56e1096806bf",
         arm64_linux:  "907e281424fec5e6cf892a814aef4389a997cf329a36252aed2e7accc4ff0c4a",
         x86_64_linux: "144d5c25764c14ee4b43ce821da5078952e126be15bcdc5ccb67d13f04a2e080"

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
