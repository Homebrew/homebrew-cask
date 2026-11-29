cask "font-jf-open-huninn" do
  version "2.1"
  sha256 "9d5bf4932d31fe94c18cd8cfddc98bc1b14ce10f4e354c682179db290a99c825"

  url "https://github.com/justfont/open-huninn-font/releases/download/v#{version}/jf-openhuninn-#{version}.ttf"
  name "jf open huninn"
  name "jf open 粉圓"
  desc "Rounded sans serif for Traditional Chinese text in Taiwan"
  homepage "https://justfont.com/huninn/"

  font "jf-openhuninn-#{version}.ttf"

  zap :not_required
end
