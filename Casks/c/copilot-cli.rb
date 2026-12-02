cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.119"
  sha256 arm:          "82190f6ef0b302002a32d3edbe9346e37920da3792b54f739a1eb0b49f726bb0",
         intel:        "04db1c218d12dc13b6066ed3075430baf6600a6efc7f2b1102e60fafb05fb1ca",
         arm64_linux:  "e4559593be2846f894187ad960c31198816273307c3a8a7cd7800452efced5df",
         x86_64_linux: "196e9265e0cc37308c99b9286244833bdc82db572284595b2ff08969fa745fce"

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
