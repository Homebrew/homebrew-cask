cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "68.9.0"
  sha256 arm:          "7fd818ae2adb587a121323585fb9067ed151c030dc45d01c11c5e4e6e35e3c88",
         intel:        "45308dbc4ec0b95ab6ccdcbc890b7cc7b992410f809638aa7f9cd714be54c330",
         arm64_linux:  "73595d7a69dbf34e4b4ca34144f01be40fc3b3dfa796e1cdfaf3c3345378b136",
         x86_64_linux: "1ffafda68bfcf42db542c6f02c8827130867fccb0111ff91e8ec5f9323fc6ed2"

  on_macos do
    depends_on macos: :ventura

    zap trash: [
      "~/.now",
      "~/Library/Application Support/com.vercel.cli",
      "~/Library/Caches/com.vercel.cli",
    ]
  end
  on_linux do
    zap trash: [
      "~/.cache/com.vercel.cli",
      "~/.local/share/com.vercel.cli",
      "~/.now",
    ]
  end

  url "https://registry.npmjs.org/@vercel/vc-native-#{os}-#{arch}/-/vc-native-#{os}-#{arch}-#{version}.tgz"
  name "Vercel CLI"
  desc "Command-line interface for Vercel"
  homepage "https://vercel.com/docs/cli"

  livecheck do
    url :url
    strategy :npm
  end

  binary "package/bin/vercel"
  binary "package/bin/vercel", target: "vc"
end
