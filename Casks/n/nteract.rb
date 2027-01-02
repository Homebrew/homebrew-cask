cask "nteract" do
  version "2.11.1,202701012332"
  sha256 "68de2bc676e7847ab7dfe3957df7935bb389ed54d04f914e8a2cce98a7547a14"

  url "https://github.com/nteract/desktop/releases/download/v#{version.csv.first}-stable.#{version.csv.second}/nteract-stable-darwin-arm64.dmg"
  name "nteract"
  desc "Interactive computing suite"
  homepage "https://github.com/nteract/desktop"

  livecheck do
    url "https://github.com/nteract/desktop/releases/download/stable-latest/latest.json"
    regex(/v?(\d+(?:\.\d+)+)(?:[._-]stable)?[._-](\d+(?:\.\d+)*)/i)
    strategy :json do |json, regex|
      match = json["version"]&.match(regex)
      next unless match

      match.values_at(1, 2).compact_blank.join(",")
    end
  end

  depends_on arch: :arm64
  depends_on :macos

  app "nteract.app"

  uninstall launchctl: "io.nteract.runtimed",
            delete:    [
              "/usr/local/bin/nb",
              "/usr/local/bin/runt",
            ]

  zap trash: [
    "~/Library/Application Support/nteract",
    "~/Library/Application Support/org.nteract.desktop",
    "~/Library/Caches/nteract",
    "~/Library/Caches/org.nteract.desktop",
    "~/Library/WebKit/org.nteract.desktop",
  ]
end
