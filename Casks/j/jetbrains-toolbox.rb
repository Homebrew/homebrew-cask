cask "jetbrains-toolbox" do
  arch arm: "-arm64"
  os macos: "dmg", linux: "tar.gz"

  version "3.10.2,3.10.2.90612"
  sha256 arm:          "0d72a7ff4fb1055da7e44e0f0540b8f31fd5e06c7a96d93a4f91a1fbcddccd43",
         intel:        "05e83868f67480cd2eb43cd6ef87b09d0344ab5b0a40b668e06d09323d5942c7",
         arm64_linux:  "eb55133c46b35fd8ab95b95c92d97b9342657780f5b6dec57dd84a54baa85810",
         x86_64_linux: "c63fb5a1cf2e18b3b246d653709a87d58a182b47fda04d700ebde07bf8abf057"

  on_macos do
    app "JetBrains Toolbox.app"

    uninstall launchctl: [
                "application.com.jetbrains.app.daemon.*",
                "com.jetbrains.toolbox",
              ],
              quit:      "com.jetbrains.toolbox",
              signal:    ["TERM", "com.jetbrains.toolbox"]

    zap trash: [
          "~/Library/Application Support/JetBrains/Toolbox",
          "~/Library/Caches/JetBrains/Toolbox",
          "~/Library/Logs/JetBrains/Toolbox",
          "~/Library/Preferences/com.jetbrains.toolbox.plist",
          "~/Library/Preferences/com.jetbrains.toolbox.renderer.plist",
          "~/Library/Saved Application State/com.jetbrains.toolbox.savedState",
        ],
        rmdir: [
          "~/Library/Application Support/JetBrains",
          "~/Library/Caches/JetBrains",
          "~/Library/Logs/JetBrains",
        ]
  end
  on_linux do
    binary "jetbrains-toolbox-#{version.csv.second}#{arch}/bin/jetbrains-toolbox"

    zap trash: [
          "~/.cache/JetBrains/Toolbox",
          "~/.config/autostart/jetbrains-toolbox.desktop",
          "~/.local/share/applications/jetbrains-toolbox.desktop",
          "~/.local/share/icons/hicolor/scalable/apps/jetbrains-toolbox.svg",
          "~/.local/share/JetBrains/Toolbox",
        ],
        rmdir: [
          "~/.cache/JetBrains",
          "~/.local/share/JetBrains",
        ]
  end

  url "https://download.jetbrains.com/toolbox/jetbrains-toolbox-#{version.csv.second}#{arch}.#{os}"
  name "JetBrains Toolbox"
  desc "JetBrains tools manager"
  homepage "https://www.jetbrains.com/toolbox-app/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=TBA&latest=true&type=release"
    strategy :json do |json|
      json["TBA"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
