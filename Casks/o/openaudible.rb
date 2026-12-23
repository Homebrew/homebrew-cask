cask "openaudible" do
  version "5.4"
  sha256 "86a448900d664e36376bf2dd64cc36b13d5cbd3c49240d00cbab8fcfd705e5a5"

  url "https://github.com/openaudible/openaudible/releases/download/v#{version}/OpenAudible_#{version}.dmg"
  name "OpenAudible"
  desc "Audiobook manager for Audible users"
  homepage "https://openaudible.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OpenAudible.app"

  zap trash: "~/Library/Preferences/org.openaudible.openaudible.plist",
      rmdir: "~/Library/OpenAudible"
end
