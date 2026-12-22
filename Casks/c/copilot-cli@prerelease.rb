cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-4"
  sha256 arm:          "f429f6d8c7f0339292871466ce761c993e999d475115fa7d7828d1b45556e2c1",
         intel:        "eb03173d4d0b062b73900e3cecbf13fab2a01e1bb01d6b99bd53e50919734837",
         arm64_linux:  "5f7440026810f590ef06ec2fc125b2be98b8c76ef83a928662988f7b609e89c5",
         x86_64_linux: "066d13ea3c6b4640717d8a08cffdb392407e372295079acdf1327389de88495e"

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
