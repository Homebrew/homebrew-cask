cask "vesktop" do
  arch arm: on_system_conditional(linux: "-arm64")
  os macos: "-universal.dmg", linux: ".AppImage"

  version "1.7.3"
  sha256 arm:          "952dd6cc9ca5c5bfe12e9ecaf5bd83677a0ec3183aa3a3b0c70f51bed58643ca",
         intel:        "952dd6cc9ca5c5bfe12e9ecaf5bd83677a0ec3183aa3a3b0c70f51bed58643ca",
         arm64_linux:  "1184740241d55dc9475c6ac281695270fe74dd730b9b9172e217e967511af53f",
         x86_64_linux: "274b0d9bd1a4408aec5579f0ba577c4efa14610cab086943b2660cc937d7efe3"

  on_macos do
    depends_on macos: :ventura

    app "vesktop.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.vencord.vesktop.sfl*",
      "~/Library/Application Support/vesktop",
      "~/Library/Caches/dev.vencord.vesktop",
      "~/Library/Caches/dev.vencord.vesktop.Shipit",
      "~/Library/HTTPStorages/dev.vencord.vesktop",
      "~/Library/Preferences/dev.vencord.vesktop.plist",
      "~/Library/Saved Application State/dev.vencord.vesktop.savedState",
    ]
  end
  on_linux do
    app_image "Vesktop-#{version}#{arch}.AppImage", target: "Vesktop.AppImage"

    zap trash: "~/.config/vesktop"
  end

  url "https://github.com/Vencord/Vesktop/releases/download/v#{version}/Vesktop-#{version}#{arch}#{os}"
  name "Vesktop"
  desc "Custom Discord App"
  homepage "https://github.com/Vencord/Vesktop"

  livecheck do
    url "https://github.com/Vencord/Vesktop/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
end
