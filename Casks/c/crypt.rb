cask "crypt" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.1.0,9a8681433955b18a3975e21612ce1dcc77b321faa190437c4882fa98497f7e36"
    sha256 "9a8681433955b18a3975e21612ce1dcc77b321faa190437c4882fa98497f7e36"
  end
  on_intel do
    version "0.1.0,5c9974a553c3e4624a9b18c54d0e6f3b025a7d5211590b80c0a524309c3b4a79"
    sha256 "5c9974a553c3e4624a9b18c54d0e6f3b025a7d5211590b80c0a524309c3b4a79"
  end

  url "https://anoma.ly/release/crypt/files/#{version.csv.second}/Crypt-macos-#{arch}.dmg"
  name "Crypt"
  desc "Local-first mail client"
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
  depends_on macos: :ventura

  app "Crypt.app"
  binary "#{appdir}/Crypt.app/Contents/Helpers/inboxctl"

  uninstall quit:   "ly.anoma.inbox",
            script: {
              executable:   "#{appdir}/Crypt.app/Contents/Helpers/inboxctl",
              args:         ["service", "stop"],
              must_succeed: false,
            }

  zap trash: [
    "#{appdir}/.inbox-update-*",
    "~/Library/Application Support/ly.anoma.inbox",
    "~/Library/Preferences/ly.anoma.inbox.plist",
  ]
end
