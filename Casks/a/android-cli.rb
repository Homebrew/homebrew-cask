# typed: strict
# frozen_string_literal: true

cask "android-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "1.1.17205650"
  sha256 arm:          "700b00634cbf14b0c86772df34000cb4d4f3737adb155b50475b6a98f65651d5",
         intel:        "a50c0cb4398b5272eec60bee2986a8d432e3d6bdef4865f96b1580b39976ed45",
         arm64_linux:  "5445dc858cd1f92ffb6c1dfed8e24c99f60784f8fb9fd94992b7b93681b9149b",
         x86_64_linux: "9f1f16d70fb7b760920750161a51d2b91f82af6493b04b8c06c6cad938d7bd3d"

  url "https://dl.google.com/android/cli/#{version}/#{os}_#{arch}/android"
  name "Android CLI"
  desc "Command-line interface for Android app development with AI agents"
  homepage "https://developer.android.com/tools/agents/android-cli"

  livecheck do
    url "https://dl.google.com/android/cli/latest/#{os}_#{arch}/METADATA"
    regex(/version=v?(\d+(?:\.\d+)+)/i)
  end

  conflicts_with cask: "android-commandlinetools"

  binary "android"

  zap trash: [
    "~/.android",
    "~/Library/Android",
  ]
end
