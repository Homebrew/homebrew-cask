cask "rpgp" do
  version "0.1.6"
  sha256 "e05ef04f7ebe503a5f327831130a4a066392bd06bbe28305e31f2747d2b60339"

  url "https://github.com/jzbz/rpgp/releases/download/v#{version}/rpgp-v#{version}-macos-universal.zip"
  name "rPGP"
  desc "Manage OpenPGP certificates and keys"
  homepage "https://rpgp.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "rPGP.app"

  zap trash: "~/Library/Saved Application State/app.rpgp.rPGP.savedState"

  caveats <<~EOS
    Your keys live in ~/Library/Application Support/rpgp/ and the certificate
    store in ~/Library/Application Support/pgp.cert.d/. Neither is removed by
    `brew uninstall`, including with --zap: losing a secret key is permanent,
    so deleting them is left to you.
  EOS
end
