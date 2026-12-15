cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.127"
  sha256 arm:          "5d01215b726bb229f5ae2963837024a2a965b05adb100d139d9ff762b22627e1",
         intel:        "30b9bede5c914aebee37e7c2ca213dc85026b60234fab60be1ff63341c5b058b",
         arm64_linux:  "ea3888daf6943926314b7ea8f95bfd7eea0a71b2d584390d75c5673ce328936a",
         x86_64_linux: "45b89ba5c4ccb245998b6fd389598772dbf2bb74438de1100602bac64dd1b797"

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
