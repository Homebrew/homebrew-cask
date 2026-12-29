cask "teamwork-graph-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.6.3"
  sha256 arm:          "7819054673b4a85b97d1f74e1c4d52e986a0a8629dd9c28c00846bc0d4c4dfe0",
         intel:        "b996250cb9d17caff0814c5a5489780a27610210028c2866acc49cef7dbbd886",
         arm64_linux:  "5dee3ce9df76b3dc450b09331422bd84b3b4e4032c55b6f4c79eae4b2c0cedc8",
         x86_64_linux: "425f56ba2f5fccbbbaef66862bd21cfe06668e830361a3234cbe09273cb26a9f"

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
