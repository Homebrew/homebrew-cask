cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.126-2"
  sha256 arm:          "a08faf3a4f05d7acdb934229403fd52176f3f3de6383b1add5afcf61e45a8db7",
         intel:        "c766b21f482cc874486ff876a1898cce364c87447669993bfbd0b4299cace19c",
         arm64_linux:  "46216e661be83aba80fe2cfea4cdd110ea0f5114b02022e0b08914a6d44d1cdb",
         x86_64_linux: "237bcb7d98f21952707b43448e04db72f4de7d0b0da10c35f9203a224a67a14c"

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
