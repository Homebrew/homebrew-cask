cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.128-0"
  sha256 arm:          "0cd293beae0346bb559ac6b4fb0440de9e61200a6dfef99a9193178fb33862aa",
         intel:        "57b58f75143b14c816526ca40a456522a9652b9a70f59c596b1e640d0a6a8d16",
         arm64_linux:  "74460541917f5e5d1f77571fa31baa4b8a78a23e812215c0b304504e10faf30e",
         x86_64_linux: "1b336b5f021db4806baf7e4b4ee4b34c0fe8a4866a0933288ced1890cc65a535"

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
