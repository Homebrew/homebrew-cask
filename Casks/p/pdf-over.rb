cask "pdf-over" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.4.9"
  sha256 arm:   "80b46027a64c36547de58a65ea6644ebe9f46daf531c9cbf2ceea59551c3f299",
         intel: "a375486dab901ca3881c63d323a1b3a5ebfefb1da59cce5bbe6b85e7b2da724a"

  url "https://github.com/a-sit/PDF-Over/releases/download/pdf-over-#{version}/PDF-Over-#{version}-#{arch}.dmg"
  name "PDF-Over"
  desc "Digitally sign PDFs with the Austrian Buergerkarte or ID Austria"
  homepage "https://technology.a-sit.at/en/software/pdf-over/"

  depends_on :macos

  app "PDF-Over.app"

  zap trash: [
    "~/.pdf-over",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/at.a-sit.pdf-over.sfl*",
    "~/Library/Saved Application State/at.a-sit.PDF-Over.savedState",
  ]

  caveats do
    depends_on_java "8+"
  end
end
