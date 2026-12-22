cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.1,19c20bea94b01ba7c1717c19db013d8049dcd2208b2e196131bee1cf37e10fe1"
    sha256 "19c20bea94b01ba7c1717c19db013d8049dcd2208b2e196131bee1cf37e10fe1"
  end
  on_intel do
    version "0.3.1,acdd0f281479b71b106cc3d773523d8b56db993e201dda19fedd3c64013c681c"
    sha256 "acdd0f281479b71b106cc3d773523d8b56db993e201dda19fedd3c64013c681c"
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
