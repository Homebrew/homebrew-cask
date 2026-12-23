cask "there" do
  version "2.1.2"
  sha256 "e40a77fc433fd65137e9f031ace11de469f94789ea8c44930af998cad56eeb94"

  url "https://github.com/dena-sohrabi/There/releases/download/v#{version}/There.zip"
  name "There"
  desc "Tool to display the local times of friends, teammates, cities or any time zone"
  homepage "https://there.pm/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "There.app"

  uninstall signal: ["TERM", "pm.there.There"]

  zap trash: [
    "~/Library/Application Scripts/group.pm.there.There",
    "~/Library/Application Scripts/pm.there.There",
    "~/Library/Application Support/There",
    "~/Library/Caches/pm.there.There",
    "~/Library/Containers/pm.there.There",
    "~/Library/Group Containers/group.pm.there.There",
    "~/Library/Logs/There",
    "~/Library/Preferences/pm.there.There.plist",
  ]
end
