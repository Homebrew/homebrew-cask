cask "grayjay" do
  arch arm: "arm64", intel: "x64"

  version "25"
  sha256 arm:   "9ce2f8a55fb6352dbe2126f44dbb1e723a6c10cf6e403a1c89069ace9cc5658e",
         intel: "b5400985375913f758b03b6c3d4d16e7878c79cb33c10c9b2f94653344bfacc4"

  url "https://updater.grayjay.app/Apps/Grayjay.Desktop/#{version}/Grayjay.Desktop-osx-#{arch}-v#{version}.zip"
  name "Grayjay desktop"
  desc "Multi-platform video player"
  homepage "https://grayjay.app/desktop/"

  livecheck do
    url "https://updater.grayjay.app/Apps/Grayjay.Desktop/VersionLastMacOS.json"
    strategy :json, &:to_s
  end

  depends_on :macos

  app "Grayjay.app"

  zap trash: [
    "~/Library/Application Support/Grayjay",
    "~/Library/Caches/Grayjay",
  ]
end
