cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.2.2,cb19452be727ac024d69b2cec85599d3a52b3cceee64fe309dfda1861f3374c5"
    sha256 "cb19452be727ac024d69b2cec85599d3a52b3cceee64fe309dfda1861f3374c5"
  end
  on_intel do
    version "0.2.2,99da1058588c66bdf9e3822e88e7794f40bf2dafa165d1f818f9dcf37db13eb0"
    sha256 "99da1058588c66bdf9e3822e88e7794f40bf2dafa165d1f818f9dcf37db13eb0"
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
