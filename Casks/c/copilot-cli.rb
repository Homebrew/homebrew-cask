cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.126"
  sha256 arm:          "fac953d1df20b42c9706651f5ca30a723b6abcdb9e279c24c6736282540c9a00",
         intel:        "678698e49b316487713ae45f2ef0c69eafb9720071661228516d36a246ea6bc4",
         arm64_linux:  "ac1b84c394cec8e747dd6c6128d4ef9ee03b4fd2b3ab637c563f6666e42c67e7",
         x86_64_linux: "cccd33be5ef9ccdeb6a3257079a8f8f83b62c9d567079cb77d0084bf1d66ea9a"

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
