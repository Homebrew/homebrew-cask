cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.4,8306e9fff1e19c9fa26f03e0716426a776cf35975bcce5b9ee50fb48eb1f90ef"
    sha256 "8306e9fff1e19c9fa26f03e0716426a776cf35975bcce5b9ee50fb48eb1f90ef"
  end
  on_intel do
    version "0.3.4,3b97b5cef77751d926d45a5b0646efd8f8f5d57a0b7917ed39a230725fa3c18a"
    sha256 "3b97b5cef77751d926d45a5b0646efd8f8f5d57a0b7917ed39a230725fa3c18a"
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
