cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.3,86b9d3e39be240a48ef0c6cb39acc1c0d73c8b5ff537a5a952b4f146d885fe35"
    sha256 "86b9d3e39be240a48ef0c6cb39acc1c0d73c8b5ff537a5a952b4f146d885fe35"
  end
  on_intel do
    version "0.3.3,c86f8b50121b0fd7604479fb56d0f209632c6c87dc52f3a93c338e150a436fe3"
    sha256 "c86f8b50121b0fd7604479fb56d0f209632c6c87dc52f3a93c338e150a436fe3"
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
