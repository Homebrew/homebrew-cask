cask "dot" do
  version "2.4.4"
  sha256 "a2f3ff87b03ae113b1741b14db8461bda80c126bf19cc3b8a797dfc8e85d963f"

  url "https://github.com/prateekkeshari/dot-releases/releases/download/v#{version}/Dot-#{version}.dmg"
  name "Dot"
  desc "Menu bar calendar with meeting reminders"
  homepage "https://www.trydot.app/"

  depends_on macos: :ventura

  app "Dot.app"

  uninstall quit: "com.dot.app"

  zap trash: [
    "~/Library/Application Scripts/com.dot.app",
    "~/Library/Caches/com.dot.app",
    "~/Library/Containers/com.dot.app",
  ]
end
