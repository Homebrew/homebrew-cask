cask "droppy" do
  version "17.0.5"
  sha256 "afc9a92a24605bf4f099410a395dc4e67697de444bdf39a8b031f2f410208f27"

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
