cask "doxygen-app" do
  arch arm: "arm", intel: "intel"

  version "1.19.0"
  sha256 arm:   "2cd741aa34eec57b023c7e033cc67f769819499e257376b883f4b4b3c6fc0298",
         intel: "78d3dc967216067782616bcd97b3714f3da4c977c0afb0fb072717d0d5b31b62"

  url "https://www.doxygen.nl/files/Doxygen-#{version}-#{arch}.dmg"
  name "Doxygen"
  desc "Generate documentation from source code"
  homepage "https://www.doxygen.nl/"

  livecheck do
    url "https://www.doxygen.nl/download.html"
    regex(/href=.*?Doxygen[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
  end

  depends_on macos: :sequoia

  app "Doxygen.app"

  zap trash: [
    "~/Library/Preferences/org.doxygen.Doxywizard.plist",
    "~/Library/Preferences/org.doxygen.plist",
    "~/Library/Saved Application State/org.doxygen.savedState",
  ]
end
