cask "droppy" do
  version "17.0.3"
  sha256 "db9d008a71029db44aea12d62705195fd8545440ee61987fa4e0fd653308ca5f"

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
