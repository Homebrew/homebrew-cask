cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.5"
  sha256 arm:          "248a6aab7d4815664d893af28bd1e191dadb7a0f0d4742e36eba019cfda7da47",
         intel:        "248a6aab7d4815664d893af28bd1e191dadb7a0f0d4742e36eba019cfda7da47",
         arm64_linux:  "2c731977fac234767602c38f368294a4a85597b7e8b28cff9e774480c43a551a",
         x86_64_linux: "23e531c0e4726356343b3b709a93c53a2bd5193187b4fe720bdd255fa6952ae1"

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
