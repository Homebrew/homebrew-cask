cask "moneypenny" do
  version "1.0"
  sha256 "27bbce1267562ad89937719ac627ee9a6bf2bb3f5b52e8bbb2b01d882c7a1b57"

  url "https://apps.metaebene.me/dl/moneypenny/#{version}/Moneypenny-#{version}.dmg"
  name "Moneypenny"
  desc "MCP server giving language models read-only access to MoneyMoney"
  homepage "https://apps.metaebene.me/en/moneypenny"

  livecheck do
    url "https://apps.metaebene.me/moneypenny/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Moneypenny.app"

  uninstall launchctl: "me.metaebene.moneypenny.agent",
            quit:      "me.metaebene.moneypenny"

  zap trash: [
    "~/Library/Caches/me.metaebene.moneypenny",
    "~/Library/HTTPStorages/me.metaebene.moneypenny",
    "~/Library/Preferences/me.metaebene.moneypenny.plist",
  ]
end
