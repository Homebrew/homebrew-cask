cask "plasticity" do
  arch arm: "arm64", intel: "x64"

  version "26.2.13"
  sha256 arm:   "9dddc3773a5306126701aea156f5c1e8cb2ebdcb18bd633204d36f22ca46ee54",
         intel: "f8854c8fa5075d1b6ef4c847ea3ebb8b6250fb7fc39441554ef7760e1a17b73a"

  url "https://github.com/nkallen/plasticity/releases/download/v#{version}/Plasticity-darwin-#{arch}-#{version}.zip"
  name "Plasticity"
  desc "3D modeling software for concept artists and designers"
  homepage "https://www.plasticity.xyz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Plasticity.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.plasticity.sfl*",
        "~/Library/Application Support/Plasticity",
        "~/Library/Logs/Plasticity",
        "~/Library/Preferences/com.electron.plasticity.plist",
      ],
      rmdir: "~/.plasticity"
end
