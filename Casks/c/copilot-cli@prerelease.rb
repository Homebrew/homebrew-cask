cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-2"
  sha256 arm:          "27daf29838bea0d113e2e38011f0cd30990394ad0d35a49a3ccafd26e2656b88",
         intel:        "be20187784f8b4224397a667ed5f2871be7769ffeb56b41a250f1bc153e730c0",
         arm64_linux:  "f4737a2ba016dc00d887aa1c7a651e3bce42cedcb8705aa1b7e6983e833f51dd",
         x86_64_linux: "3642784b5c4df4b32bda1246cd566e0320e5eac62d426458224557de84291714"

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
