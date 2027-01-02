cask "reactotron" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "4.2.6"
  sha256 arm:          "8c5040cb51f1ac7ec6171fb1a11124f051d5d7fe529f545e78249f42a09d6e7d",
         intel:        "b3568df11fb4b1325f0726beb62d472327a171f8583c6557ef6316b3a6d459e1",
         x86_64_linux: "c4046ca7ee941e7addcc0f0e33f48d375bcf6ae1c637debbffb1c80d44029694"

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
