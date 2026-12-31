cask "annotate" do
  version "1.10.0"
  sha256 "9ffa49f557993faedef841c2ac1eea3316b408137c40d56d8b00674526514f58"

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
