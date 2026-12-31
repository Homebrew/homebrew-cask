cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.6,21ad2a0e7821f6a79bbe83335cd351762d8ab1177825eb5d0ce6cd9283b99b58"
    sha256 "21ad2a0e7821f6a79bbe83335cd351762d8ab1177825eb5d0ce6cd9283b99b58"
  end
  on_intel do
    version "0.3.6,cdcf146cf0814a0ec57d125fdac24456de054753e1c3cdfdf413a7fe5204cf49"
    sha256 "cdcf146cf0814a0ec57d125fdac24456de054753e1c3cdfdf413a7fe5204cf49"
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
