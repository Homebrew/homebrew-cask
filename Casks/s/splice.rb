cask "splice" do
  arch arm: "aarch64", intel: "amd64"

  version "5.5.0"
  sha256 arm:   "fcf1fb0a2ca06560a4fb5c9b7f7bbef2da9804e3f113b50ffcfab996f141e1e4",
         intel: "ef03ac432dc32408f40665398d27a13d5fc1385eb9ba8a9c679f90c7fb706063"

  url "https://desktop.splice.com/conveyor/stable/splice-#{version}-mac-#{arch}.zip"
  name "Splice"
  desc "Browse and preview sounds from Splice’s entire catalog"
  homepage "https://splice.com/"

  livecheck do
    url "https://desktop.splice.com/conveyor/stable/appcast-#{arch}.rss"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Splice.app"

  uninstall quit: "com.splice.Splice"

  zap trash: [
    "~/Library/Application Support/*Splice*",
    "~/Library/Caches/com.splice*",
    "~/Library/HTTPStorages/com.splice.Splice",
    "~/Library/Preferences/com.splice*",
  ]
end
