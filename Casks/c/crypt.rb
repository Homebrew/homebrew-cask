cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.3.9,da87a19e90d48307ae8f8cf311540de1569160f6ab2743395342bf3b36ee6199"
    sha256 "da87a19e90d48307ae8f8cf311540de1569160f6ab2743395342bf3b36ee6199"
  end
  on_intel do
    version "0.3.9,0b8aeb5db0d80c8b0b13156d3831e2d54a6b5309e89cc72d45bdffd64c62e63b"
    sha256 "0b8aeb5db0d80c8b0b13156d3831e2d54a6b5309e89cc72d45bdffd64c62e63b"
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
