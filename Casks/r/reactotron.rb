cask "reactotron" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "3.11.1"
  sha256 arm:          "e514989e9e4efd4baa753e15bd368bfd928e3f1cf3af3f29df5e2176116796bb",
         intel:        "d65806eb531dd68967db9eeef61bea72677b8038d08b138fd2bb53bdfc46fa96",
         x86_64_linux: "7e6c1ef2d6103f9114adef2d4a4168f4d836fdea2d8b7c6f4a2ed51823d0a5ab"

  on_macos do
    auto_updates true

    app "Reactotron.app"

    zap trash: [
      "~/Library/Application Support/Reactotron",
      "~/Library/Logs/Reactotron",
      "~/Library/Preferences/com.reactotron.app.helper.plist",
      "~/Library/Preferences/com.reactotron.app.plist",
      "~/Library/Saved Application State/com.reactotron.app.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Reactotron-#{version}.AppImage", target: "Reactotron.AppImage"

    zap trash: "~/.config/Reactotron"
  end

  url "https://github.com/infinitered/reactotron/releases/download/reactotron-app%40#{version}/Reactotron-#{version}#{os}"
  name "Reactotron"
  desc "Desktop app for inspecting React JS and React Native projects"
  homepage "https://github.com/infinitered/reactotron"

  # Upstream publishes multiple packages in the same repository and, due to the
  # number of packages that are updated around the same time, the most recent
  # releases may not be for the app. This check searches for `reactotron-app`
  # releases, as the `GithubReleases` strategy may be unreliable in this
  # scenario.
  livecheck do
    url "https://github.com/infinitered/reactotron/releases?q=reactotron-app+prerelease%3Afalse"
    regex(%r{href=["']?[^"' >]*?/tag/reactotron-app(?:%40|@)v?(\d+(?:\.\d+)+)["' >]}i)
    strategy :page_match
  end
end
