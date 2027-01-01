cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.7,0731b269bc290b8ee656c98f78dde68a9487b019ffbbb3d5c40139a126150a5e"
    sha256 "0731b269bc290b8ee656c98f78dde68a9487b019ffbbb3d5c40139a126150a5e"
  end
  on_intel do
    version "0.3.7,046f8dfe0be3189081b05d0388faa6798eca5d488047f887f2ffae681d3e8e01"
    sha256 "046f8dfe0be3189081b05d0388faa6798eca5d488047f887f2ffae681d3e8e01"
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
