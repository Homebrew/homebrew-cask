cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.125-1"
  sha256 arm:          "f55e10e70b33b783c688059e31e0bf47c8bdc5be434a8f44f55324d75b3e6038",
         intel:        "bede668177c0dde56ef3804cf659546650c5c499975a535fe02223479eeec48b",
         arm64_linux:  "20afecbc57cbdb830ec487cfd74bdb909ce1a13d85e67a82392be3aac6a0b179",
         x86_64_linux: "142f865ea2e2da302e05c9b205bc12110e132579bc8e2bbfa94a98db9e3f8ab1"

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
