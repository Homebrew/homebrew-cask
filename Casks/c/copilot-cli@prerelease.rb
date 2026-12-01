cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.118-3"
  sha256 arm:          "4324b3162b482fd070b33d56c895640856bd6de9df30d461e45e8a28f43f6f38",
         intel:        "5a095842cad14188af5f852300859a2e4a5848ea123b3f004e35928f2be90618",
         arm64_linux:  "b59407fc0e684a52cc7de4fd5ebf2927bc29bd1619e9c4c75ff6d39efef3107a",
         x86_64_linux: "f320259c4227958e6a5cde376200f9fabc5cd4c1b892c353301a4cad4dbece32"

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
