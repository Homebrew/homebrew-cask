cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.125-0"
  sha256 arm:          "483603880ea12837a36b5438ee829dcfeb6901889f9ae6c24308341bc0fed20a",
         intel:        "ad8f6c8443e24886b5f8abfc6484b828e48c04bfa1dd3224f3a82af54e5c14cb",
         arm64_linux:  "9bc2888a6ae3aba59751f3899ead7de8c8665f7b500ad97cf74266fd4ab60122",
         x86_64_linux: "30a3286690547a83b27b78695f138407668a7ff77ce4f9b66a86944ae720b456"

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
