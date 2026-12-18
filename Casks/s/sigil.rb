cask "sigil" do
  arch arm: "arm64", intel: "x86_64"

  version "2.8.7"
  sha256 arm:   "5e8d9679ad656b3b337324de41b9c5bf7c92aa06e359ad3f449fdbc2b6c44390",
         intel: "23e07cf8437e23da8540c0b6d0341734371802c1fe5799423baa7d85a9cb2e04"

  url "https://github.com/Sigil-Ebook/Sigil/releases/download/#{version}/Sigil.app-#{version}-Mac-#{arch}.txz"
  name "Sigil"
  desc "EPUB ebook editor"
  homepage "https://sigil-ebook.com/"

  livecheck do
    url "https://raw.githubusercontent.com/Sigil-Ebook/Sigil/master/version.xml"
    strategy :xml do |xml|
      xml.elements["//current-version"]&.text&.strip
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Sigil.app"

  zap trash: [
    "~/Library/Application Support/sigil-ebook",
    "~/Library/Preferences/com.sigil-ebook.Sigil.app.plist",
    "~/Library/Saved Application State/com.sigil-ebook.Sigil.app.savedState",
  ]
end
