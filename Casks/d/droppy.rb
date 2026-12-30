cask "droppy" do
  version "17.0.6"
  sha256 "3c0c55f7f739911814bc685a0d09906664451bd5dc1ffdc42bdd6143680ef918"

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
