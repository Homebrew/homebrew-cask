cask "handy" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.10.4"
  sha256 arm:          "3070f02ab8b6fba6b7c6540d3799c27be20e45edeaa30294f79639c17356a6ff",
         intel:        "71b17539c52a615ba8c7f702e6e67e95f3bb5565495632b05562682039397093",
         arm64_linux:  "cb2be0a171b6da2d47b76e120ba5532fee7147d3df6ce7cdd0e32467330b1cf1",
         x86_64_linux: "ebed987f91924d5feb5a0593729a31fe6f25aa86de6e340900918a5def0409c1"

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
