cask "superintendent" do
  arch arm: "arm64", intel: "x64"

  version "8.0.6"
  sha256 arm:   "06cbc20c86052b903cee4905aee677a13092b9f77b704d9d9a8b773193b9f535",
         intel: "2d50dae4ab485a8fdca0f5e4e08c6d4c0f8bef2e4bf0a2439f27ac2aa538b13e"

  url "https://github.com/tanin47/superintendent/releases/download/v#{version}/Superintendent-#{version}-darwin-#{arch}.dmg"
  name "superintendent"
  desc "Your SQL workspace for CSVs and databases"
  homepage "https://superintendent.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Superintendent.app"

  zap trash: [
    "~/Library/Application Scripts/S6482XAL5E.tanin.superintendent",
    "~/Library/Application Scripts/tanin.superintendent",
    "~/Library/Application Support/CrashReporter/Superintendent Helper (Renderer)_*.plist",
    "~/Library/Application Support/CrashReporter/Superintendent Helper_*.plist",
    "~/Library/Application Support/CrashReporter/Superintendent_*.plist",
    "~/Library/Application Support/superintendent",
    "~/Library/Caches/tanin.superintendent.direct*",
    "~/Library/Containers/tanin.superintendent",
    "~/Library/Group Containers/S6482XAL5E.tanin.superintendent",
    "~/Library/HTTPStorages/tanin.superintendent.direct",
    "~/Library/Preferences/ByHost/tanin.superintendent.direct.ShipIt.*.plist",
    "~/Library/Preferences/tanin.superintendent.direct.plist",
  ]
end
