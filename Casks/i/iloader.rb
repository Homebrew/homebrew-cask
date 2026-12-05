cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.4"
  sha256 arm:          "ab1af2d31126767afc3649afb4ccef718365784959e38f535031703611e2c82a",
         intel:        "ab1af2d31126767afc3649afb4ccef718365784959e38f535031703611e2c82a",
         arm64_linux:  "6eaa193194bd9595477db59af197aa1fbc7396205fb473ec1780fa32d507b311",
         x86_64_linux: "2905df5dd9eb46603b2ac214889258c11096f9216aada9ad5a7a2de265b229ea"

  on_macos do
    auto_updates true

    app "iloader.app"

    zap trash: [
      "~/Library/Application Support/me.nabdev.iloader",
      "~/Library/Caches/me.nabdev.iloader",
      "~/Library/WebKit/me.nabdev.iloader",
    ]
  end
  on_linux do
    app_image "iloader-linux-#{arch}.AppImage", target: "iloader.AppImage"

    zap trash: "~/.local/share/me.nabdev.iloader"
  end

  url "https://github.com/nab138/iloader/releases/download/v#{version}/#{os}"
  name "iloader"
  desc "iOS Sideloading Companion"
  homepage "https://iloader.app/"
end
