cask "teamwork-graph-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.5.0"
  sha256 arm:          "2f08a68b2a1b4bf9b825727cab1bcd426cb3249ad1fcd368a7dc397ec16f1bad",
         intel:        "d689ee5e24d476268a6a3e45cdf227562349f84682891ebd360df7d7fee00ec1",
         arm64_linux:  "588060e5cbae56b658e9aeecea0cb53a99bdd6ededfb088d33691c494d049a1a",
         x86_64_linux: "e3e2c8df73cc8f94c6a30f640acc668e7e0a201e5ad75ce4b9150985fe1173be"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://teamwork-graph.atlassian.com/cli/twg-#{os}-#{arch}-v#{version}"
  name "Teamwork Graph CLI"
  desc "Command-line interface for Atlassian Teamwork Graph"
  homepage "https://developer.atlassian.com/cloud/twg-cli"

  livecheck do
    url "https://teamwork-graph.atlassian.com/cli/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "twg-#{os}-#{arch}-v#{version}", target: "twg"
  generate_completions_from_executable "twg-#{os}-#{arch}-v#{version}", "completion", "script", base_name: "twg"

  uninstall launchctl: "com.atlassian.twg.upkeep"

  zap trash: [
    "~/.config/twg",
    "~/.twg",
    "~/Library/Caches/twg",
    "~/Library/LaunchAgents/com.atlassian.twg.upkeep.plist",
  ]
end
