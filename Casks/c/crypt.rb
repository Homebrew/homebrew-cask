cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.2,fe166a4d7bb63b100a0d65d7770a450b4df30d5ddc013340049b48175837d5f6"
    sha256 "fe166a4d7bb63b100a0d65d7770a450b4df30d5ddc013340049b48175837d5f6"
  end
  on_intel do
    version "0.3.2,7566bc55fb279c51eb332c497568ec9aaeb02836675a2e0c666e3e09b0fc0efa"
    sha256 "7566bc55fb279c51eb332c497568ec9aaeb02836675a2e0c666e3e09b0fc0efa"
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
