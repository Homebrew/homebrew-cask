cask "gold-vm-manager" do
  version "1.7.20"
  sha256 "dc684bd921d73ee7921db99bd9fe3f32d609b3e42affa1cd7ab3f09ea742811e"

  url "https://github.com/wbw20000/gold-vm-manager/releases/download/v#{version}/Gold-VM-Manager-#{version}-arm64.dmg"
  name "Gold VM Manager"
  desc "Free open-source macOS VM manager with isolated Linux VMs via Tart"
  homepage "https://goldvmmanager.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Gold VM Manager.app"

  zap trash: [
    "~/.gold-vm-manager",
  ]
end
