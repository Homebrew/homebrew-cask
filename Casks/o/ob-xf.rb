cask "ob-xf" do
  version "1.1.0"
  sha256 "b5c90a17f8da6a4f97f3a35cdeebbd727259586096280e26155f1bc106b75807"

  url "https://github.com/surge-synthesizer/OB-Xf/releases/download/v#{version}/ob-xf-macOS-v#{version}.dmg"
  name "OB-Xf"
  desc "Virtual analog synthesizer"
  homepage "https://surge-synth-team.org/ob-xf/"

  depends_on :macos

  pkg "ob-xf-macOS-v#{version}.pkg"

  uninstall pkgutil: [
              "org.surge-synth-team.ob-xf.app.pkg",
              "org.surge-synth-team.ob-xf.clap.pkg",
              "org.surge-synth-team.ob-xf.component.pkg",
              "org.surge-synth-team.ob-xf.resources.pkg",
              "org.surge-synth-team.ob-xf.vst3.pkg",
            ],
            delete:  "/Applications/OB-Xf.app"

  zap trash: "~/Library/Application Support/OB-Xf.settings"
end
