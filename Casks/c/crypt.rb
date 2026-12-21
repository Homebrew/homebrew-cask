cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.2.3,c07a139967f217c4b5cf35e2eb9445a26166bf1dd0d5c9f1d1f53f3313d827f9"
    sha256 "c07a139967f217c4b5cf35e2eb9445a26166bf1dd0d5c9f1d1f53f3313d827f9"
  end
  on_intel do
    version "0.2.3,9b126e498da87203cf863de343c091f069516dac049a17a16a30f97479501566"
    sha256 "9b126e498da87203cf863de343c091f069516dac049a17a16a30f97479501566"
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
    "~/Library/Preferences/ly.anoma.inbox.plist",
  ]
end
