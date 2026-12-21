cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.6.1"
  sha256 arm:          "2ac443bfe96c5e8272283ec43891854d5c5fdfaeb7865de350e5ac11bafb9096",
         intel:        "c481c8c77bf369fed4d195fb2034d6a61cb5a98e6ed5b1a1e95de5cddb76192a",
         arm64_linux:  "23974ff728f3657dfdf53ebeec6fbd435220d509eb5cdcdf3531513d148d854e",
         x86_64_linux: "299f49e67dc645a3fbd8c5e325de73fc4751fa5f605faf1f0e14f030e9947241"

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
