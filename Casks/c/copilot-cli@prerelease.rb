cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.122-1"
  sha256 arm:          "e237916449516662db01e7b40a5cd5a2f600b6fb81d7010f9650776174a3f1d1",
         intel:        "bb65f1186f4b3946cb07a0f1d4c948981a0dcce97b6f66fe61aef934b901504f",
         arm64_linux:  "553501fd21fbb3d029df1313517f1f7e29d42726d0e4199126058b8950bc3a97",
         x86_64_linux: "9af5acb6c40ea6b45030de848cb6b68b73dc9f23f867b8fadc08acaa38afbbba"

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
