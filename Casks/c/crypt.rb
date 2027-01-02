cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.11,c30984f476456b287aebaf8666a0c15d67a24ce7591a03c0d073c0dac7f9e2c8"
    sha256 "c30984f476456b287aebaf8666a0c15d67a24ce7591a03c0d073c0dac7f9e2c8"
  end
  on_intel do
    version "0.3.11,fec4c50ccb12a14d77f110a5311e0d7da67071c37fe34df0fa95c7ab0640231a"
    sha256 "fec4c50ccb12a14d77f110a5311e0d7da67071c37fe34df0fa95c7ab0640231a"
  end

  url "https://anoma.ly/release/crypt/files/#{version.csv.second}/Crypt-macos-#{arch}.dmg"
  name "Crypt"
  desc "Email client"
  homepage "https://anoma.ly/crypt/"

  livecheck do
    url "https://anoma.ly/release/crypt/desktop/stable.json"
    strategy :json do |json|
      version = json.dig("release", "version")
      sha256 = json.dig("release", "targets", "macos-#{arch}-dmg", "sha256")
      next if version.blank? || sha256.blank?

      "#{version},#{sha256}"
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Crypt.app"
  binary "#{appdir}/Crypt.app/Contents/Helpers/inboxctl"

  uninstall quit:   "ly.anoma.inbox",
            script: {
              executable:   "#{appdir}/Crypt.app/Contents/Helpers/inboxctl",
              args:         ["service", "stop"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/ly.anoma.inbox",
    "~/Library/Logs/Crypt",
    "~/Library/Preferences/ly.anoma.inbox.plist",
  ]
end
