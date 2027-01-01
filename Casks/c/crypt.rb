cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.8,aeb4d738c2eeee4a70499107cea29036abe9d55e27638d0b8bd596006a69402b"
    sha256 "aeb4d738c2eeee4a70499107cea29036abe9d55e27638d0b8bd596006a69402b"
  end
  on_intel do
    version "0.3.8,bea53a9afd041647edc5e15abf9442a954e4a08749962b1d4f8fbecac2abb407"
    sha256 "bea53a9afd041647edc5e15abf9442a954e4a08749962b1d4f8fbecac2abb407"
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
