cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.6.0"
  sha256 arm:          "184ef77709591684d3ac7ef278afa2d5e0d9ba46bf67d1869f5e5a2500f83e60",
         intel:        "7150c521a6e2cb550a26b45010a9d7ac2fdbd57d4a4f5f8725e265c6f8763966",
         arm64_linux:  "706515fb67b91a75880e8bd334ef0dd313fb211adbd084948bc65fa557bc730c",
         x86_64_linux: "58414315f313a17d6b50b0b917f88584c030c358b466f084059092e85af47393"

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
