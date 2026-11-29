cask "font-noto-sans-mono" do
  version "2.014"
  sha256 "090cf6c5e03f337a755630ca888b1fef463e64ae7b33ee134e9309c05f978732"

  url "https://github.com/notofonts/latin-greek-cyrillic/releases/download/NotoSansMono-v#{version}/NotoSansMono-v#{version}.zip"
  name "Noto Sans Mono"
  desc "Monospaced Noto typeface for Latin, Greek and Cyrillic"
  homepage "https://notofonts.github.io/"

  livecheck do
    url :url
    regex(/^NotoSansMono-v?(\d+(?:\.\d+)+)$/i)
  end

  font "NotoSansMono/unhinted/variable/NotoSansMono[wdth,wght].ttf"

  zap :not_required
end
