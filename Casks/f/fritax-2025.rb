cask "fritax-2025" do
  # NOTE: "2025" is not a version number, but an intrinsic part of the product name
  version "25.3.32"
  sha256 :no_check

  url "https://standalone.webupdate.ringler.ch/download?canton=FR&type=NP&taxyear=2025&channel=PROD&os=mac"
  name "FriTax 2025"
  desc "Tax declaration for the canton of Fribourg for the fiscal year 2025"
  homepage "https://www.fr.ch/impots/personnes-physiques/fritax/telecharger-fritax"

  livecheck do
    url :url
    regex(/FRITax[._-]2025[._-](\d+(?:\.\d+)+)[._-]Setup\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on :macos

  installer script: {
    executable: "#{staged_path}/Installateur FriTax 2025.app/Contents/MacOS/JavaApplicationStub",
    args:       [
      "-q",
      "-dir",
      "#{Dir.home}/Applications/FriTax 2025",
    ],
  }

  uninstall quit:   [
              "com.install4j.NP-FR-2025.557",
              "com.install4j.NP-FR-2025.81",
            ],
            script: {
              executable: "#{Dir.home}/Applications/FriTax 2025/FriTax 2025 désinstallateur.app/Contents/MacOS/JavaApplicationStub",
              args:       ["-q"],
            }

  zap trash: [
        "~/Desktop/FriTax 2025 de",
        "~/Desktop/FriTax 2025 fr",
        "~/Library/Preferences/com.install4j.NP-FR-2025.*.plist",
        "~/Library/Saved Application State/com.install4j.NP-FR-2025.*.savedState",
      ],
      rmdir: "~/Applications/FriTax 2025"
end
