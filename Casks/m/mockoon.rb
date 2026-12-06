cask "mockoon" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"
  name_start = on_system_conditional macos: "mockoon.setup.", linux: "mockoon-"

  version "9.11.0"
  sha256 arm:          "0f1a41b56d7b67474854c2f65fed638f6975a84535db469225da84aa3dadad8f",
         intel:        "affa5fa2ff309d499d0ef684ca404d81fe64dca07afda597dec1ae3a3c392312",
         arm64_linux:  "c2e561ebb25fed943e053dd3eadfd6f616fdf21f2c6fab26df3eab4a569caf35",
         x86_64_linux: "aca589c1661d9e7aaee0aa16a2a1588ecbe135a07dd9418cb2334119e69aae5b"

  on_macos do
    depends_on macos: :ventura

    app "Mockoon.app"

    zap trash: [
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
