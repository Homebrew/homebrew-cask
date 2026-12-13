cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.1.0"
  sha256 arm:          "f6b4466a0559b666bfd8692d05016d6f8241af22230b1b3574ef57c3e8ed1a60",
         intel:        "c6d518f3015a3a72e2adf025f61d74bbd735381de437899eed8b34e9f6bc1b0f",
         arm64_linux:  "9c91f28057a5e316a8327ab60dadc8851e822c38b7f5ac61da667ce77b215d83",
         x86_64_linux: "831f49fd904b5a0ff5c3ff61f4ea8122dd5b2606cda69eafbbc53c55d63b0e01"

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
