cask "overview" do
  version "1.4.0-beta"
  sha256 "51cb1a514faac44e9fb4c5319f46534a12d2d87ed3c5a0fba68c00abcfb4f8c9"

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
