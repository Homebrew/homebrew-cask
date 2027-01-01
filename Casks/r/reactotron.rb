cask "reactotron" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "4.2.5"
  sha256 arm:          "af93bc6778cf536d44f824abd033620d9376656f3d5b2fc8466a6d7ce54738cf",
         intel:        "6ae9f2d1053b8670345191f7bff460288399358299341eee2994659a0f3ae239",
         x86_64_linux: "b4ce1141aa5f29bc95752fd7b13e750e425aa3e7f4c449d953f5a3b9e1f9a6f4"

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
