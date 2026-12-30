cask "recognizeme" do
  arch arm: "arm64", intel: "x86_64"

  version "1.9.0"
  sha256 arm:   "819df9101ea1de6b9a2564b801117fd0267f1fafc414f138c4d20402613339a7",
         intel: "5e31ce94a60dff996af818335c65df8d8c361ba9581521b3a0331ac94b8c7551"

  url "https://github.com/RyoShiori/RecognizeMe/releases/download/v#{version}/RecognizeMe-#{version}-#{arch}.pkg"
  name "RecognizeMe"
  desc "Unlock with face recognition"
  homepage "https://github.com/RyoShiori/RecognizeMe"

  depends_on macos: ">= :sequoia"

  pkg "RecognizeMe-#{version}-#{arch}.pkg"

  uninstall quit:    "ryo.RecognizeMe",
            pkgutil: [
              "ryo.RecognizeMe.pkg.app",
              "ryo.RecognizeMe.pkg.prefpane",
              "ryo.RecognizeMe.pkg.settingsapp",
            ],
            delete:  [
              "/Applications/RecognizeMe.app",
              "/Applications/RecognizeMe Settings.app",
              "/Library/PreferencePanes/RecognizeMe.prefPane",
            ]

  zap trash: "~/Library/Preferences/ryo.RecognizeMe.plist"
end
