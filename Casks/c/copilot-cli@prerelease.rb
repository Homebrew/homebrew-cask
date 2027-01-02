cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-26"
  sha256 arm:          "9d0739f565488c27ca5ebf400b8a066cc53fd71bf17e75b57fcd3dc284d8afa0",
         intel:        "097df88673cf67211ec21c2c6e42dc489471bf908112e5e60782e7a444818956",
         arm64_linux:  "00595b4cce06bf4e0292149e83f3e2c290e40a67d28ea8fa27691ac9d94d4a48",
         x86_64_linux: "57c3258f7ad8c116d9dcce652ec1a995fdfe9f5495064a13063bf370a79f090b"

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
