cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.11.1"
  sha256 arm:          "d77116762ebcc2e67ceeb7d5450761fa6cbefd6e5187f1332b83c904a38f16ec",
         intel:        "d177c68e7eb42e25bb983c851965803dbfb3000a1b793f0b6f40a0255058450b",
         arm64_linux:  "3037dc8fcf0ae2c34456fcc7b7d403beda5bfe84f520b256f064f241399ca14a",
         x86_64_linux: "ded1f836fe06dfeb6d12762dc2cf3abc64e52bceeb4d97eea45d7a54e66bf826"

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
