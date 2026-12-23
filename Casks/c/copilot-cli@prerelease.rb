cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-6"
  sha256 arm:          "8fd7e82d079ca3c50fe5a4c7de3cf0452b53d7279f6dcab8fae501c9d31244a6",
         intel:        "5bbaa341412893d8ed7ea455deb14cbdc66b7710f0d06b0f12275027740fa2a9",
         arm64_linux:  "ad431ae039bbc56b63507b5892023ff43bd43347b447a6f0d4a411551de012b1",
         x86_64_linux: "89cff30927d92c2834fe97e5dfb46f475f0ab6177d878b2fbb7767cb4f2aded2"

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
