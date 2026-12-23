cask "freepdf" do
  version "6.0.3"
  sha256 "765afdb2057cccaa8c162fbada1bcf15e599e3b17bd03494bf5110a785b62789"

  url "https://github.com/zstar1003/FreePDF/releases/download/v#{version}/FreePDF_v#{version}_macOS.dmg"
  name "FreePDF"
  desc "Reader that supports translating PDF documents"
  homepage "https://github.com/zstar1003/FreePDF"

  depends_on :macos

  app "FreePDF.app"

  uninstall quit: "com.zstar.freepdf"

  zap trash: [
    "~/Library/Application Support/FreePDF",
    "~/Library/Caches/FreePDF",
  ]
end
