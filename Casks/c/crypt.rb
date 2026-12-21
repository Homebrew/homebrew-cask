cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.2.7,71e5c80c5df65a6b8d9f6fa5dcd2e71a4c2d798341fdd8b098a5724b6bd89b1b"
    sha256 "71e5c80c5df65a6b8d9f6fa5dcd2e71a4c2d798341fdd8b098a5724b6bd89b1b"
  end
  on_intel do
    version "0.2.7,d15f6a9aedf1bd99e4e65af80a6250e41838be41964503c8580bd635aaa3d320"
    sha256 "d15f6a9aedf1bd99e4e65af80a6250e41838be41964503c8580bd635aaa3d320"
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
