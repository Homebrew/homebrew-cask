cask "livebook" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.19.12"
  sha256 arm:          "9832252d1cbeda10774df7a95777e3589ccc144fcd4a7fe55bdc363bb5fd722a",
         intel:        "f6a57b3a96f53035ec43b8810728ac05ff617c856cf4f49086a5444d9b41dbe1",
         arm64_linux:  "e833446012355e6c92de015f3536649731384d9f378e126ce278977a39c42744",
         x86_64_linux: "b45080fd5c7e51593123cf7500796991f19dedf7131d71d7de1b00ba6588f638"

  on_macos do
    app "Livebook.app"

    zap trash: [
      "~/Library/Application Support/livebook",
      "~/Library/Logs/Livebook.log",
    ]
  end
  on_linux do
    app_image "Livebook-linux-#{arch}.AppImage", target: "Livebook.AppImage"

    zap trash: [
      "~/.local/share/livebook",
      "~/.local/share/Livebook",
    ]
  end

  url "https://github.com/livebook-dev/livebook/releases/download/v#{version}/Livebook-#{os}-#{arch}.#{url_end}"
  name "Livebook"
  desc "Code notebooks for Elixir developers"
  homepage "https://livebook.dev/"

  auto_updates true
  conflicts_with cask: "livebook@nightly"
end
