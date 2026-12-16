cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.128-2"
  sha256 arm:          "f94efdbcd6860d5fb02719c5485e079f9152ed59e054a120c0cef13f5e88dd3d",
         intel:        "b92c9f36700e6a072fd7f16cdb21451335e3dc38ec3e9da45a86bc78ff5543c1",
         arm64_linux:  "59766546071d938bd6b46cd8d843186dfa0c31c0c5b40d21f8dad58dbc9286ca",
         x86_64_linux: "f8b2796127fd9df5f26d4fd9e540628f24dda1d47a3d9cd4ff44cf453ef7041d"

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
