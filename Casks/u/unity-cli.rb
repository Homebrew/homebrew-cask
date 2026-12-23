cask "unity-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.4.0"
  sha256 arm:          "020ff1048dd150027e01fec970520474d03289fd10b6c916124f0caaa5b70e80",
         intel:        "1f8f63e870dc40b602481a6bf90473efa4c739ddfaea0e6c6d63a39c34cbc20f",
         arm64_linux:  "1c7dae30b77cd926503e57cf083dc76af7320cdd524ac905066083ba2032168e",
         x86_64_linux: "1999af4083c9b226e5d7d55e3c11e4532f4878271516ce033fdf876c04247d91"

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
  generate_completions_from_executable "unity-#{os}-#{arch}", base_name: "unity", shell_parameter_format: :cobra
end
