cask "readest" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "0.12.36"
  sha256 arm:          "57f31344839b3934af7abcda9b7ad558c493dfe3a005ab848992860630019880",
         intel:        "57f31344839b3934af7abcda9b7ad558c493dfe3a005ab848992860630019880",
         arm64_linux:  "1eda22ab116a6ae1e58fa5af6ec7fa3e574ceddebb52829d62494e58a9028dd9",
         x86_64_linux: "143a4b329406a58f2bbce3ddf9836f085c6c32fdba54f2791901d22f3c84ffb9"

  on_macos do
    auto_updates true
    depends_on macos: :monterey

    app "Readest.app"

    zap trash: [
      "~/Library/Application Support/com.bilingify.readest",
      "~/Library/Caches/com.bilingify.readest",
      "~/Library/Caches/readest",
      "~/Library/Logs/com.bilingify.readest",
      "~/Library/Preferences/com.bilingify.readest.plist",
      "~/Library/WebKit/com.bilingify.readest",
      "~/Library/WebKit/readest",
    ]
  end
  on_linux do
    app_image "Readest_#{version}_#{arch}.AppImage", target: "Readest.AppImage"

    zap trash: [
      "~/.cache/AppImage-Cache/com.bilingify.readest",
      "~/.cache/com.bilingify.readest",
      "~/.local/share/com.bilingify.readest",
    ]
  end

  url "https://github.com/readest/readest/releases/download/v#{version}/Readest_#{version}_#{os}"
  name "Readest"
  desc "Ebook reader"
  homepage "https://readest.com/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
