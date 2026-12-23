cask "weasis" do
  arch arm: "aarch64", intel: "x86-64"

  version "4.8.2"
  sha256 arm:   "67e89d0280cec11a9ff38f037e8f54af4d8cd88c2b75476b4ac6db3670dadcfe",
         intel: "8802939fd3f7fdcde723f7d362492c9b8e58e4fecb0beb7f2aac3c40b177370f"

  url "https://github.com/nroduit/Weasis/releases/download/v#{version}/Weasis-#{version}-#{arch}.pkg"
  name "Weasis"
  desc "Free DICOM viewer for displaying and analyzing medical images"
  homepage "https://weasis.org/en/index.html"

  livecheck do
    url "https://weasis.org/en/api/release/api.json"
    strategy :json do |json|
      json["version"]&.tr("v", "")
    end
  end

  auto_updates true
  depends_on :macos

  pkg "Weasis-#{version}-#{arch}.pkg"

  uninstall pkgutil: [
              "org.weasis.launcher",
              "org.weasis.viewer",
            ],
            delete:  "/Applications/Weasis.app"

  zap trash: [
    "~/.weasis",
    "~/Library/Saved Application State/org.weasis.launcher.savedState",
  ]
end
