cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.127-2"
  sha256 arm:          "73117db37d79783421b655b45b1b31cb8bd5e2c3c348b4b1e703d1ea715e5618",
         intel:        "d4ec002591fe82ef89aeb6c6f9ddac19d7914db70cf2060e809dbf94af035900",
         arm64_linux:  "3615e5b064a9fbe57022d99f175bd183c6fbaf02716e4ca91b662eb09cd46396",
         x86_64_linux: "901f87720e2ee10e3452aaa5783bdb436e893b77f279c3c949f48068aeac8e75"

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
