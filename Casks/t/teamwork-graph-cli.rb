cask "teamwork-graph-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.6.2"
  sha256 arm:          "f627d13460244ab59ad2bf8e4a6dd93f5726d65fc3d1523733afd27e2fac9981",
         intel:        "516c188fbb39be77989101353efa156386c3692d76c7c883301b8b37e905cea9",
         arm64_linux:  "23f9e22680d9bc66de5e21e86f7e68a631cb9ac1104ac075ee6058cf8a55783c",
         x86_64_linux: "9a7c0bae2fb1f650c2ef85332fdc9e2e17df4131446961845c31965dd005b08e"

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
