cask "affine" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: ".zip", linux: ".appimage"

  version "0.27.5"
  sha256 arm:          "5cae1e3b4513314aec50ca51fdca0ac723df3b1b2c7b36bfcadaf0fa3e2eb52f",
         intel:        "22f2a4d6d9072a1f1c093e21b590c6ec6f05e629f36b5810af33e80ee9e8a750",
         x86_64_linux: "1d0fca660b10d8aac7a1279114da3e227b5a5cb4117cfbb4ecdadf5ba3353447"

  on_macos do
    depends_on macos: :monterey

    app "AFFiNE.app"

    zap trash: [
      "~/Library/Application Support/AFFiNE",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/pro.affine.app.sfl*",
      "~/Library/Logs/AFFiNE",
      "~/Library/Preferences/pro.affine.app.plist",
      "~/Library/Saved Application State/pro.affine.app.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "affine-#{version}-stable-linux-#{arch}.appimage", target: "AFFiNE.AppImage"

    zap trash: "~/.config/AFFiNE"
  end

  url "https://github.com/toeverything/AFFiNE/releases/download/v#{version}/affine-#{version}-stable-#{os}-#{arch}#{url_end}"
  name "AFFiNE"
  desc "Note editor and whiteboard"
  homepage "https://affine.pro/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
