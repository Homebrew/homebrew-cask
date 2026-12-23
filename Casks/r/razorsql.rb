cask "razorsql" do
  arch arm: "_aarch64"

  version "11.1.0"
  sha256 arm:   "c940cce12ce7af6b6b244ca21e7ed9c6016f68b33b468a42337e87d6bd84b423",
         intel: "bdb2101481d4ffbc8a9d1893e938d1043e44002a444479b9c9be071b614cfb11"

  url "https://s3.amazonaws.com/downloads.razorsql.com/downloads/#{version.dots_to_underscores}/razorsql#{version.dots_to_underscores}#{arch}.dmg"
  name "RazorSQL"
  desc "SQL query tool and SQL editor"
  homepage "https://razorsql.com/"

  livecheck do
    url "https://razorsql.com/download_mac.html"
    regex(/href=.*?razorsql[._-]?v?(\d+(?:[._]\d+)+)#{arch}\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match[0].tr("_", ".") }
    end
  end

  depends_on :macos

  app "RazorSQL.app"

  zap trash: [
    "~/.razorsql",
    "~/Library/RazorSQL",
  ]
end
