cask "plasticity" do
  arch arm: "arm64", intel: "x64"

  version "26.2.14"
  sha256 arm:   "f0563d502e320b0ec01da95cb116aed62624f97fe3b160f846e9455e8079bf7c",
         intel: "d85d47f9cc1e8df7e8c0fe3b5b779b49cc91553b71b5d3fbd345045b190a20e9"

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
