cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "68.2.0"
  sha256 arm:          "a91bad68ed31ed2f167f6f756cb7ebca56e08449fb46c046ee3a28665cefe66d",
         intel:        "7ab1d451986c5b129b6b906797717d83c9005ad49a0aa00af7b26e63b772b534",
         arm64_linux:  "13ce72c51bfbbbd4d30522e645fb5860785d733eed3f57bfe292cf70588d2454",
         x86_64_linux: "80293ad051467f4299b7feab0d874ad315ba4ed0c1ab752d79009d97a20cc845"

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
