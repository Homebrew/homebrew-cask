cask "forel" do
  version "1.3.0"
  sha256 "d9c2f0f3aed819a89fce0769dd27c2978d7bd6ac5ef9998ead3936b772b114d1"

  url "https://github.com/lab421/forel/releases/download/v#{version}/Forel-v#{version}.dmg"
  name "Forel"
  desc "Rule-based file automation"
  homepage "https://forel-app.github.io/"

  auto_updates true
  depends_on macos: :sonoma

  app "Forel.app"

  uninstall quit: "com.lab421.forel"

  zap trash: [
    "~/Library/Application Support/com.lab421.forel",
    "~/Library/Caches/com.lab421.forel",
    "~/Library/HTTPStorages/com.lab421.forel",
    "~/Library/Preferences/com.lab421.forel.licensing.plist",
    "~/Library/Preferences/com.lab421.forel.plist",
  ]
end
