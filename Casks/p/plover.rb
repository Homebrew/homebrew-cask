cask "plover" do
  version "5.4.3"
  sha256 "f8ddf07f5f48978ce6a41ba177b7ecd99136b3b391cb9831810dfe2fa5a1aaf3"

  url "https://github.com/openstenoproject/plover/releases/download/v#{version}/plover-#{version}-macosx_26_0_universal2.dmg"
  name "Plover"
  desc "Stenotype engine"
  homepage "https://opensteno.org/plover/"

  livecheck do
    url :url
    regex(/v?(\d+(?:\.\d+)+[\w.]+)/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Plover.app"

  zap trash: "~/Library/Application Support/plover"
end
