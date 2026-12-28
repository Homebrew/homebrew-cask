cask "droppy" do
  version "17.0.4"
  sha256 "714383bcab2db0564e7fc8dab34fd5a99f0b8f76972162d7f8f8cdddb8c3339e"

  url "https://droppy-releases.jordylegrand.workers.dev/app-releases/Droppy-#{version}.dmg"
  name "Droppy"
  desc "Drag and drop file shelf"
  homepage "https://getdroppy.app/"

  livecheck do
    url "https://droppy-releases.jordylegrand.workers.dev/app-releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Droppy.app"

  zap trash: [
    "~/Library/Application Support/Droppy",
    "~/Library/Application Support/iordv.Droppy",
    "~/Library/Caches/iordv.Droppy",
    "~/Library/Preferences/iordv.Droppy.plist",
  ]
end
