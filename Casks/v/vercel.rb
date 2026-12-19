cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.5.1"
  sha256 arm:          "c7eb07074612e995ba5c1e05aacdb8bc6058b6afdb86b7411e4aa2212a3d52de",
         intel:        "67a7dc6d845da5c7af6c9343cf34aee86252a07b79a686581df83721256229f1",
         arm64_linux:  "748de04b563eee3da029343376964557095188056fc37899cba7b8f4adb590ec",
         x86_64_linux: "17b984e7c6fd7e421c80eb5e06147a0fc25260e872ee116878a122bcc361137f"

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
