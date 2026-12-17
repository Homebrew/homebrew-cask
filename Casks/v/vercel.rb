cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.4.0"
  sha256 arm:          "64590dde878793e432f1317f4c6d553921d6e9c29f986a8acfa5184108fd7a53",
         intel:        "47a855f1a8178ca34733f9695e5c648fd3b63e44c503ad0f8845116cf0a410e8",
         arm64_linux:  "b60c9b5cccfadea7dbc797651541bf496cce3fed83e3d797d63550caf2504dd1",
         x86_64_linux: "8e8db3df94f09b2753390ee1dddff348180feb575f440691ffa3a80f3143a473"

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
