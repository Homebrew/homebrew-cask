cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-11"
  sha256 arm:          "95e02b6eddcfa21c09ba09c3a51aef639d6f39f1bdda77773d64081a1407f2cf",
         intel:        "b9007774a9204e27121f8479464284b324db513210288e53f83915e84246f2bb",
         arm64_linux:  "c91440df2cb846a1e5cd996112213659305dba0f80af8af03f5ffbe42a6e8f68",
         x86_64_linux: "50bb6b1bbbcdb1dec76cd5cf3c666b8b51f2d62d1dbcca85a1e2a64ce20204dd"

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
