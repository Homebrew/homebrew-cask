cask "teamwork-graph-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.6.0"
  sha256 arm:          "a49e24cf15d69e12177f7f2d3acf2c5f04b0d6210c40f38e65a0f190393dd56c",
         intel:        "e1f93e9aa0341ba5bdb1994f6f42e1fa41c71fc6e2ba451d0a529bb41b94b8ae",
         arm64_linux:  "0d2cd676f7def3d0663226468ac35d83ec43ab4d3614c600f3ebcbfec6fe4142",
         x86_64_linux: "bcd85b11073101f73ca92fa8b7da882f528928e235db66b2013f34a594be591f"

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
