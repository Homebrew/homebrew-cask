cask "lens" do
  arch arm: "-arm64"

  version "2026.12.180832"
  sha256 arm:   "153e9cb74bb2d4b9850292b793945ad714d9cb9d711e518c7cc6b07c6d10a6d9",
         intel: "ebc98610ba49cfd477aec90da41debc2ca1c3082610ff845ef2ed640100b875c"

  url "https://api.k8slens.dev/binaries/Lens-#{version}-latest#{arch}.dmg"
  name "Lens"
  desc "Kubernetes IDE"
  homepage "https://lenshq.io/"

  livecheck do
    url "https://api.k8slens.dev/binaries/latest-mac.yml"
    strategy :electron_builder do |yaml|
      yaml["version"]&.sub("-latest", "")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Lens.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.kontena-lens.sfl*",
        "~/Library/Application Support/Lens",
        "~/Library/Caches/Lens",
        "~/Library/Logs/Lens",
        "~/Library/Preferences/com.electron.kontena-lens.plist",
        "~/Library/Saved Application State/com.electron.kontena-lens.savedState",
      ],
      rmdir: "~/.k8slens"
end
