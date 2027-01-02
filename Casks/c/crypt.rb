cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.12,825f394976e147e138eb0cdf3dc002d6610c2bdaf746b6e0d93bf67a34b37170"
    sha256 "825f394976e147e138eb0cdf3dc002d6610c2bdaf746b6e0d93bf67a34b37170"
  end
  on_intel do
    version "0.3.12,f698dd0adb089c755c76badd8d885b2aa66023b10818dd7cb3df825abf2e2349"
    sha256 "f698dd0adb089c755c76badd8d885b2aa66023b10818dd7cb3df825abf2e2349"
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
