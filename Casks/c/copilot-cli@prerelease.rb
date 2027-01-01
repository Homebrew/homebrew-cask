cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-23"
  sha256 arm:          "b17f273e3f995ffadd62ea619a5c58aa88753b48f1faa71673dfe92ced426990",
         intel:        "ac6628aeb439b52502e38d02aa346d8c24be228f107f1e6496a56651ca67973e",
         arm64_linux:  "e88285ea55298a5f70503d73fcc14e7807c0e241753535fd5a9ec83effe7a036",
         x86_64_linux: "3e2399d07684319edb99010931a7bc185d9a75eb17ba8f7d7946b9652f536fc4"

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
