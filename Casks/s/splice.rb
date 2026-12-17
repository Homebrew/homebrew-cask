cask "splice" do
  arch arm: "aarch64", intel: "amd64"

  version "5.5.1"
  sha256 arm:   "a691d24224d15e8fbc0c55cad59b6d38295a777af7279b50be968d58e599f8e7",
         intel: "c0945dcf68545f557a01e634e2647bad2bea487765918ef5f01042d10421c243"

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
