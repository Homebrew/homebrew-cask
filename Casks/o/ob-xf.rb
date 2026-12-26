cask "ob-xf" do
  version "1.1.2"
  sha256 "44382082c240203baaff312a57453994a71106b5779036733619e38a1f6b95e0"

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
