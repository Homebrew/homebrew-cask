cask "annotate" do
  version "1.9.0"
  sha256 "656758cd048738a047d68e8c3ac95d9623f14231564b1146f079dc7a963238d7"

  url "https://github.com/epilande/Annotate/releases/download/v#{version}/Annotate-#{version}.dmg"
  name "Annotate"
  desc "Keyboard-driven screen annotation tool"
  homepage "https://github.com/epilande/Annotate/"

  auto_updates true
  depends_on macos: :sonoma

  app "Annotate.app"

  zap trash: [
    "~/Library/Application Scripts/com.epilande.Annotate",
    "~/Library/Containers/com.epilande.Annotate",
  ]
end
