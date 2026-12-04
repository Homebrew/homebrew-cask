cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "68.6.0"
  sha256 arm:          "372a1a7609c6d70e7c24efa74ee68481ba279d832417e343c86b6fd85454e056",
         intel:        "04fecc08dda91e4fa322c47a387c22c02b61ed7b85cef6cd6d611c8baad71ce2",
         arm64_linux:  "d3359f5ef7c90fcc6a6665534c0642d3e854e4134e30bd8c932b30205fa0c1de",
         x86_64_linux: "33e560323cbfd2240d8de9ce73197cf732834a69e7e37d5c6fd74859c7f8ce00"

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
