cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.119-0"
  sha256 arm:          "7bcd1b5d8330c26d548c0c8f45236693824daea2da87a883aafac26c7dc68800",
         intel:        "a0ef0bc6bf98a83ab203d0e351764094c174bf2e893da4f692e29ffaec638435",
         arm64_linux:  "605610c5942d23433805ae687acba9e7da0935422e87a2ac23768f091f74fc7e",
         x86_64_linux: "c450ef20b4d02e50fadf0da7ea86f842dc143cda73f04845ad9df95caf73a5d1"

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
