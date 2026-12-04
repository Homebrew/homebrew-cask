cask "android-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "1.1.17123800"
  sha256 arm:          "c9fb067299a6a86489d71ca2727655640ae7bfe0db4b812d995b32a73ba944fe",
         intel:        "9e0eb769c8590f652234b81dfd9dd5f51f3d5857418471602c7365c7c0298535",
         x86_64_linux: "fb2d7340b3169e54e456b44ad332dbb9295a6d47128db87d0f9810e729d23d3d"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://dl.google.com/android/cli/#{version}/#{os}_#{arch}/android"
  name "Android CLI"
  desc "Command-line interface for Android app development with AI agents"
  homepage "https://developer.android.com/tools/agents/android-cli"

  livecheck do
    url "https://dl.google.com/android/cli/latest/#{os}_#{arch}/METADATA"
    regex(/version=v?(\d+(?:\.\d+)+)/i)
  end

  binary "android"

  zap trash: [
    "~/.android",
    "~/Library/Android",
  ]
end
