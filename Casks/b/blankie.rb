cask "blankie" do
  version "2.2.0"
  sha256 "d73b963b204c03f049162c16981c41b3bb6ca6a2a2513c9fb5a1c12aff803226"

  url "https://github.com/codybrom/blankie/releases/download/v#{version}/Blankie.zip"
  name "Blankie"
  desc "Ambient sound mixer for creating custom soundscapes"
  homepage "https://blankie.rest/"

  no_autobump! because: :bumped_by_upstream

  depends_on macos: :tahoe

  app "Blankie.app"

  zap trash: [
    "~/Library/Application Scripts/com.codybrom.blankie",
    "~/Library/Application Scripts/group.com.codybrom.blankie",
    "~/Library/Application Support/Blankie",
    "~/Library/Caches/com.codybrom.blankie",
    "~/Library/Containers/com.codybrom.Blankie",
    "~/Library/Group Containers/group.com.codybrom.blankie",
    "~/Library/Preferences/com.codybrom.blankie.plist",
    "~/Library/Saved Application State/com.codybrom.blankie.savedState",
  ]
end
