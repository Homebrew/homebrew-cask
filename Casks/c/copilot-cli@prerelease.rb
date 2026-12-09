cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.124-3"
  sha256 arm:          "18b049a988b1212a3c05518e804b9fe9b586246a84f33c69e0c371383eda41db",
         intel:        "10e389bf0b93707948a72262495da1bca065d1199b822e9b20074d6b1d54685c",
         arm64_linux:  "174f7dbee25eb60dde8693be503b6167071a6be08098eeb47585d6020799bd87",
         x86_64_linux: "8ac1777b852aeb84a39dae1400b8b88abf248390ca894e7d48166a839eede336"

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
