cask "annotate" do
  version "1.11.0"
  sha256 "9f0037e9406cef18053191d1f8da121712d47ddd49360713ee79402b6b03939d"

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
