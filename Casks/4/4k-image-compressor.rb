cask "4k-image-compressor" do
  arch arm: "arm64", intel: "x64"

  version "27.0.0"
  sha256 arm:   "58df82d2c4bb24fef3a3ff60c9a2386f1b8c425e587ab805eec4fc082d112ad4",
         intel: "79ae7657ba8531ee39309edb3fb88b51936bbd1435b8f547fe9974e93d947c4f"

  url "https://dl.4kdownload.com/app/4kimagecompressor_#{version}_#{arch}.dmg"
  name "4K Image Compressor"
  desc "Image compressor"
  homepage "https://www.4kdownload.com/products/imagecompressor"

  livecheck do
    url "https://www.4kdownload.com/downloads"
    regex(%r{href=.*?/4kimagecompressor[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg}i)
  end

  depends_on macos: :monterey

  app "4K Image Compressor.app"

  uninstall quit: "com.openmedia.4kimagecompressor"

  zap trash: [
    "~/Library/Application Support/4kdownload.com/4K Image Compressor",
    "~/Library/Preferences/com.4kdownload.4K Image Compressor.plist",
  ]
end
