cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-15"
  sha256 arm:          "4deeab84e32477ad2f62027f6fbe84ea03ade019d5002e23cc432858a46bd245",
         intel:        "2b8058386998c57376d440f11aa29f39bc2c7e45a1375d86272b78f3f8eef1aa",
         arm64_linux:  "2a400dd046b3a099c452a64f0cd9b9219edbb022e46f619dc66b8edb19b3256c",
         x86_64_linux: "ce222d13100b0ded6c877da6bb4b0b071f01e02b3c7c55bfaeace714acf00207"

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
