cask "teamwork-graph-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.6.1"
  sha256 arm:          "ef58685c2d560b4694472c4950c7a62cce0b3254bb1d2db8b397cb3404692381",
         intel:        "601134a48bfb0dfb2dce1324773f9ac62ac1f97eb2cb502d2b542b38afceb022",
         arm64_linux:  "085be47389c61293733f80a7dbf75899b81678042a22f2e2665527c817d5a28d",
         x86_64_linux: "e6c9e6772762a11185ad2b6e02559b6dba703cf3fd6111ff9ec33ef51cd8f5d0"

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
