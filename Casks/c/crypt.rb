cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.5,ef91e3c96ef140c8a57bc9ea7640c8cf2dbc427f9ba689d9940ed5450fef7a87"
    sha256 "ef91e3c96ef140c8a57bc9ea7640c8cf2dbc427f9ba689d9940ed5450fef7a87"
  end
  on_intel do
    version "0.3.5,dd834156fa488db31474d3cbb008b4403bac32550b465a9a6e66f8f55bd6726d"
    sha256 "dd834156fa488db31474d3cbb008b4403bac32550b465a9a6e66f8f55bd6726d"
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
