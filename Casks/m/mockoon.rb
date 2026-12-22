cask "mockoon" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"
  name_start = on_system_conditional macos: "mockoon.setup.", linux: "mockoon-"

  version "9.12.0"
  sha256 arm:          "86d8f3a46bbd9ab101161a500646c695f834d5fc0eb1bbaae6254cb2e5836a5e",
         intel:        "1e23e8a52c06d3b408d984b3a9f723dacedaa13bc384050e197e3d5edeac73ba",
         arm64_linux:  "cddebd6eae05ebfbb54f2f8a6568dfe1e164b0450695224792114aa4c049c2d5",
         x86_64_linux: "e82a2e2d596cb834a3103dc836ca1f185e09544ba4d2e6c06f84d65052e6927e"

  on_macos do
    depends_on macos: :ventura

    app "Mockoon.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mockoon.app.sfl*",
      "~/Library/Application Support/mockoon",
      "~/Library/Logs/Mockoon",
      "~/Library/Preferences/com.mockoon.app.plist",
      "~/Library/Saved Application State/com.mockoon.app.savedState",
    ]
  end
  on_linux do
    app_image "mockoon-#{version}.#{arch}.AppImage", target: "Mockoon.AppImage"

    zap trash: "~/.config/mockoon"
  end

  url "https://github.com/mockoon/mockoon/releases/download/v#{version}/#{name_start}#{version}.#{arch}.#{os}"
  name "Mockoon"
  desc "Create mock APIs in seconds"
  homepage "https://mockoon.com/"

  livecheck do
    url "https://api.mockoon.com/releases/desktop/stable.json"
    strategy :json do |json|
      json["tag"]
    end
  end

  auto_updates true
end
