cask "balenaetcher" do
  arch arm: "arm64", intel: "x64"

  version "2.1.12"
  sha256 arm:          "93e01f2fc970e8f6d6fd3a5eded7c3e3bf102a31514476868a9dd72113691ebf",
         intel:        "f3b5c747450109a90482262349600f92196f9961f8f1554ca0112e8697caf043",
         x86_64_linux: "6062c6e50e7716d602506fa0568557e2c66d97f839a0f0c80b7b1dc4891ad7db"

  on_macos do
    url "https://github.com/balena-io/etcher/releases/download/v#{version}/Etcher-#{version}-#{arch}.dmg"

    depends_on macos: :ventura

    app "Etcher.app"

    uninstall quit: "io.balena.etcher.*"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.balena.etcher.sfl*",
      "~/Library/Application Support/Etcher",
      "~/Library/Preferences/io.balena.etcher.helper.plist",
      "~/Library/Preferences/io.balena.etcher.plist",
      "~/Library/Saved Application State/io.balena.etcher.savedState",
    ]
  end
  on_linux do
    url "https://github.com/balena-io/etcher/releases/download/v#{version}/Etcher-linux-x64-#{version}.zip"

    depends_on arch: :x86_64

    binary "Etcher-linux-x64/etcher"

    zap trash: "~/.config/Etcher"
  end

  name "Etcher"
  desc "Tool to flash OS images to SD cards & USB drives"
  homepage "https://balena.io/etcher"

  livecheck do
    url :url
    strategy :github_latest
  end
end
