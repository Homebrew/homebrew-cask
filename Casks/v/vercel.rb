cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.12.0"
  sha256 arm:          "83de79b7e4f4de00a4c1df19727e9c81a60e1ab8d905649b6660ce422ff088a8",
         intel:        "33bbe138d9b54fb78c0823e5603480c41f850e8a137b016cfb3b0e8eedd2bdf9",
         arm64_linux:  "d9d04b9afd58f143822a1d1513d3ee46344422357c5c512ed2b386b854bff290",
         x86_64_linux: "cf9c8e5fc3a7446f1e41bb84c5c1b13295fe4be9f1805e973ea988a2e1718489"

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
