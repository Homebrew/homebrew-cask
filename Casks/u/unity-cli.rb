cask "unity-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.3.0"
  sha256 arm:          "478c4a4accd7724657b9912b8444f85942c160e1c4108cb0b00c35ec3b1ea6ac",
         intel:        "81063ce4650d9e63cd2fc6487b62f070295fd8126cf2144e9add65f13baba6df",
         arm64_linux:  "c5f23f957121ed4f4a3b24be98dc91c5f291ce5a7eb5b64d1201131887a709c9",
         x86_64_linux: "6b2e2faf63b068d0b46316bf6a98c81fb1402b7b3587f55dd5d70e25f3c38fd0"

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
  generate_completions_from_executable "#{staged_path}/unity-#{os}-#{arch}",
                                       base_name:              "unity",
                                       shell_parameter_format: :cobra
end
