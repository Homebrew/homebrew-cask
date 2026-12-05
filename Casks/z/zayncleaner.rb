cask "zayncleaner" do
  version "1.0.2"
  sha256 "97fa6f0305214bf6b5fe0ef34f2c04f39cf588d67de9ce9afef9f3c09769ee9e"

  url "https://downloads.zaynstack.com/ZaynCleaner-#{version}-arm64.dmg"
  name "ZaynCleaner"
  desc "Clean caches, app leftovers and AI tool data"
  homepage "https://zaynstack.com/en/apps/zayncleaner/"

  livecheck do
    url :homepage
    regex(/ZaynCleaner[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "ZaynCleaner.app"

  zap trash: [
    "~/Library/Application Support/ZaynCleaner",
    "~/Library/Caches/zayncleaner",
    "~/Library/Preferences/com.zaynstack.zayncleaner.plist",
  ]
end
