cask "oscar" do
  arch arm: "ARM", intel: "Intel"
  version_prefix = on_arch_conditional intel: "20"

  version "2.2.0"
  sha256 arm:   "68246edaf88169adbd4512bbbfeb3f41f28254745d73086a0bd0aeeb226f46f8",
         intel: "457b024590d352ac3c7bfdc90c6cb981724f3a4a11d818f527a920a3d9a0347a"

  url "https://www.sleepfiles.com/OSCAR/#{version}/OSCAR#{version_prefix}-#{version}-#{arch}.dmg"
  name "OSCAR"
  desc "CPAP Analysis Reporter"
  homepage "https://www.sleepfiles.com/OSCAR/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/OSCAR.*?v?(\d+(?:\.\d+)+)(?:[._-]#{arch})?\.dmg}i)
  end

  depends_on macos: :sonoma

  app "OSCAR20.app"

  uninstall quit: "org.oscar-team.OSCAR20"

  zap trash: [
    "~/Library/Preferences/org.oscar-team.OSCAR*.plist",
    "~/Library/Saved Application State/org.oscar-team.OSCAR.savedState",
  ]
end
