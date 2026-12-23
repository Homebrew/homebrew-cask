cask "betterwispr" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "b624f5e0094695d25213678e9014463adae8018502ea3b6177bf6b41c3130e9f",
         intel: "a9c384c2a2fe3830ca2cedcc804941c7131c1036fedffa9c6f96a89d5b65d53d"

  url "https://github.com/opennookorg/betterwispr/releases/download/v#{version}/BetterWispr-#{arch}.dmg"
  name "BetterWispr"
  desc "Voice dictation and meeting notes"
  homepage "https://betterwispr.com/"

  livecheck do
    url "https://github.com/opennookorg/betterwispr/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "BetterWispr.app"

  uninstall quit: "org.betterwispr.app"

  zap trash: [
    "~/Library/Application Support/BetterWispr",
    "~/Library/Caches/org.betterwispr.app",
    "~/Library/HTTPStorages/org.betterwispr.app",
    "~/Library/Preferences/org.betterwispr.app.plist",
  ]
end
