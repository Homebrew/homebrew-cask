cask "plasticity" do
  arch arm: "arm64", intel: "x64"

  version "26.2.12"
  sha256 arm:   "4421e51f06ea9f8579874ed79d825de99b99298ca7b2aec2e05880d3cd4201b2",
         intel: "cb2ecbe1cda81e98f06f1744a045f807da1b54650488bdfce9c1139cc929aecd"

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
