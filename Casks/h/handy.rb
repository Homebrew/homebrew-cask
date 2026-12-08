cask "handy" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.10.3"
  sha256 arm:          "b3309a06ff4ed8b9347761051207827a430181038ba9d2f6f589b09032a25a83",
         intel:        "db423c517001da10947bfebd3ed67e67c5ebc2a23a4f6b90f9081a3eadbb33c6",
         arm64_linux:  "e4772378b198c87e44f04a10ee30436067c69a78b2491b37104fe09dc02e1faf",
         x86_64_linux: "4ae28542186adc8e8c2a2cbbc48db6b0b25fce61391a24e44d80a0dac85a7891"

  on_macos do
    depends_on macos: :ventura

    app "Handy.app"

    zap trash: [
      "~/Library/Application Support/com.pais.handy",
      "~/Library/Caches/com.pais.handy",
      "~/Library/LaunchAgents/Handy.plist",
      "~/Library/Logs/com.pais.handy",
      "~/Library/WebKit/com.pais.handy",
    ]
  end
  on_linux do
    app_image "Handy_#{version}_#{arch}.AppImage", target: "Handy.AppImage"

    zap trash: [
      "~/.cache/com.pais.handy",
      "~/.config/com.pais.handy",
      "~/.local/share/com.pais.handy",
    ]
  end

  url "https://github.com/cjpais/Handy/releases/download/v#{version}/Handy_#{version}_#{arch}.#{os}"
  name "Handy"
  desc "Speech to text application"
  homepage "https://handy.computer/"

  auto_updates true
end
