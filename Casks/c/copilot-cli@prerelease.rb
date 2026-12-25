cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-9"
  sha256 arm:          "897dc6df19ec1ebf00dfcf5efc4ff093aeb1ffa61a2d6aeaa03c1c4d21b8e778",
         intel:        "4c25c798d2c7ee93c1c833dc67baad37f63b58c34e034d4927847a5f61b584ce",
         arm64_linux:  "ad0d95c2e054d739d453ab0e02e419bbbade34d0ce77f073b37735e3a4366a47",
         x86_64_linux: "324758b95303fe6c6db9f1c067dbeada610cfeaabff6ab68f95c95e8b6ef4249"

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
