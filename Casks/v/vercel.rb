cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.2.0"
  sha256 arm:          "d5008164621c1228792e60e843695371bbfb2c5758efb921ce73a6462582acf8",
         intel:        "516498e724441fa93fc0e349e8a4dadaff49f34fd6dc6a60aec53407b2993786",
         arm64_linux:  "7a853f96d3098ad57b3173162580565ef6807d504e416a944a82e96e2ea8971c",
         x86_64_linux: "901f0aba685ebc91d2922a578e6911f2a57b8babed01f6f0e000cbdc14aebee7"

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
