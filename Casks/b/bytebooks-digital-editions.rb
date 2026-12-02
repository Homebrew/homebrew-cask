cask "bytebooks-digital-editions" do
  version "5.0"
  sha256 "5a52c93ba5aaaccbf454444fab658e443b59110074391a5ecb3918ccba1523ce"

  url "https://dtsbytebooks.com/digitaleditions/release/mac/ByteBooksDigitalEditions-#{version}.dmg"
  name "ByteBooks Digital Editions"
  desc "E-book reader"
  homepage "https://dtsbytebooks.com/products/digital-edition"

  livecheck do
    url "https://dtsbytebooks.com/products/digital-edition/download"
    regex(/ByteBooksDigitalEditions[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :page_match do |page, regex|
      js_file = page[%r{src=["']?/?(assets/index[._-][^"' >]+\.js)}i, 1]
      next if js_file.blank?

      js_page = Homebrew::Livecheck::Strategy.page_content("https://dtsbytebooks.com/#{js_file}")
      js_page[:content]&.scan(regex)&.map { |match| match[0] }
    end
  end

  depends_on :macos

  pkg "ByteBooks Digital Editions #{version}.pkg"

  uninstall quit:    "com.dtsbytebooks.ebooks.digitaleditions",
            pkgutil: "com.dtsbytebooks.ebooks.digitaleditions",
            delete:  "/Applications/ByteBooks Digital Editions #{version}.app"

  zap trash: [
    "~/Library/Caches/com.dtsbytebooks.ebooks.digitaleditions",
    "~/Library/HTTPStorages/com.dtsbytebooks.ebooks.digitaleditions",
    "~/Library/Preferences/com.dtsbytebooks.ebooks.digitaleditions.plist",
  ]

  caveats do
    requires_rosetta
  end
end
