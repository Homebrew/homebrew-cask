cask "unity-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.2.0"
  sha256 arm:          "0eb15090c8d563c3edda128088ecc7109b68bc3d09ca8acbc6f5c03fa235a79d",
         intel:        "e49d2c3947324f4a6a1b1c5723998a7602a47af9ee7dba1fe410e9ffc19136cd",
         arm64_linux:  "a10d350ace6ae825ec68fee509ae9c17d2bc71a2d28bc8246a7ed0ab2fa44f6b",
         x86_64_linux: "108046a0291524df1f5bd35bd682e135e2a57e2b8824364f0db98d3b744ed190"

  on_macos do
    zap trash: "~/Library/Application Support/UnityHub"
  end
  on_linux do
    zap trash: [
      "~/.cache/unityhub",
      "~/.config/unityhub",
    ]
  end

  url "https://public-cdn.cloud.unity3d.com/hub/prod/cli/#{version}/unity-#{os}-#{arch}"
  name "Unity CLI"
  desc "Command-line interface for Unity"
  homepage "https://docs.unity.com/en-us/unity-cli"

  livecheck do
    url "https://public-cdn.cloud.unity3d.com/hub/prod/cli/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "unity-#{os}-#{arch}", target: "unity"
end
