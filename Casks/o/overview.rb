cask "overview" do
  version "1.4.1-beta"
  sha256 "300ff0a882d1dda924014b3bceb6b32b385711625c244df6d7c06e51ea2f58d1"

  url "https://williampierce.io/overview/releases/v#{version}/Overview.dmg"
  name "Overview"
  desc "Create live window previews for any application"
  homepage "https://williampierce.io/overview/"

  livecheck do
    url "https://github.com/williamcpierce/Overview"
    regex(/^v?(\d+(?:\.\d+)+(?:-beta)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Overview.app"

  zap trash: [
    "~/Library/HTTPStorages/io.williampierce.Overview",
    "~/Library/Preferences/io.williampierce.Overview.plist",
  ]
end
