cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.129-0"
  sha256 arm:          "12b025a13528dc8bafbdbfe1546ba9595ce6bdc2fa352a94e08e011495808227",
         intel:        "a3f65ad5cdc3afa880993543d3ad6197e3dec2cf90c024a468104cab08d9162c",
         arm64_linux:  "33724d44838e2377a9d699dbf7eff0e2da564e9b6b9318a1471b401411a894c7",
         x86_64_linux: "f2701e70e111de6f5ac34fa2b23a9005441730cc98bbf0ee56f29feec9ae0fd2"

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
