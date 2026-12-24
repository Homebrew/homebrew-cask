cask "vercel" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "69.10.0"
  sha256 arm:          "cedbc2b8a3fb591546be5e4a7ea42f5518620245afdb6dc95c8be6822393d5e1",
         intel:        "00c09b94ce4ff2de7b637a7e92ef37f0b9ab9ca17f4cb4ef159b6ba447d32d3f",
         arm64_linux:  "eaedd761ed1b09a1ca71018897b75009f19823e33376f98d1b4740451727d803",
         x86_64_linux: "7d7ea411941aaef8ed44e1bfabbbf98ad8261bbe81c116d446ace4a413aa70c7"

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
