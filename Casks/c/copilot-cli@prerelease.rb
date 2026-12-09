cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.124-2"
  sha256 arm:          "493d4251f272e4226b843472c3b0b3f55cfba5489a1e8da263927aa3a2522f2c",
         intel:        "495a337b0a518331c84c7531e55f8dcd52d3e6d296a31a6663941eaa1fe01189",
         arm64_linux:  "7778833df783c3b320b5e13eff3bcb65b8a5c2bf829a058b0861c95ebeb594b9",
         x86_64_linux: "766ea1c060d6379fa3226414f13e95d888861045951c5b4dfcd151c1a335baa5"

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
