cask "overview" do
  version "1.3.0-beta"
  sha256 "57a6418a5d7f9b1f319192b0efd36cfc535efe770977ab4476140b5416999e71"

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
