cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.11.0"
  sha256 arm:          "177ac7562f778ec2de5fa849e77a318f77d818d16007380bb16047a42c52bcfa",
         intel:        "711439365b0e31040e52d5667031c2350f60ba19c0e00b695507c9a6654187b4",
         arm64_linux:  "58b84e6afc888969d1abd2767f23b1e69379c78a087d059c458622d24636b9ac",
         x86_64_linux: "014e2352fe60d22e047ec63f9fba9609a6d31c855b6a549cd8fdb05dd5d3c764"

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
