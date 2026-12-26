cask "freepdf" do
  version "6.0.4"
  sha256 "e34021278e0fdfa9f3a90743002b963e4323479b06168b6f320d58d9aebe005e"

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
