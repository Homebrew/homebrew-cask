cask "crisp" do
  version "1.8.2"
  sha256 "13150f9d925e29ae91a1320d5e60a7eb89bfa5ae2e229089f1fda8265173aa73"

  url "https://github.com/didriksg/Crisp/releases/download/v#{version}/Crisp.dmg"
  name "Crisp"
  desc "Menu bar display manager: DDC brightness, HiDPI, presets, virtual displays"
  homepage "https://crispmac.app/"

  auto_updates true
  depends_on macos: :sonoma

  app "Crisp.app"
  binary "#{appdir}/Crisp.app/Contents/MacOS/crispctl"

  uninstall quit:       "com.crisp.app",
            login_item: "Crisp"

  zap trash: [
    "~/Library/Application Support/Crisp",
    "~/Library/Caches/com.crisp.app",
    "~/Library/Caches/com.crisp.app.sparkle",
    "~/Library/HTTPStorages/com.crisp.app",
    "~/Library/Preferences/com.crisp.app.plist",
  ]
end
