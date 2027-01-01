cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-25"
  sha256 arm:          "e51c554e07e6b9881d919169c9941c5b504d4d711f7f62f836018102e2fa7daa",
         intel:        "371f58083973949ab5dfa368f3da89ba40434f00fcc0828334d93ec27aa9f164",
         arm64_linux:  "2ae518df31d9765f6842091c0afe7754cce5b5c56fcfa6dc87f5f97c70dd9b7e",
         x86_64_linux: "afdb2a82321c6ef1cbfc411526645892a101f8b1a47946e1e37dd039bff7d287"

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
