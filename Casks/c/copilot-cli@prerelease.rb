cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-3"
  sha256 arm:          "2c47b0b3e65bf25e34499ff326c1f667be01d27f137aa030509509df659aa835",
         intel:        "a1d3ab599518717d21770013e8377d752a287875329996ddf777a483d0172df4",
         arm64_linux:  "40178826e4fb89cffb70a8234aeeb1cc9adf51bf4d00480d99db7ff1443a7a07",
         x86_64_linux: "cd00e1fbe379ce9606a79ddec56596b492c74517b4f9a931367133e4bb20f421"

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
