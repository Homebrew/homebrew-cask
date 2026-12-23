cask "font-digohweli-old-do" do
  version :latest
  sha256 :no_check

  url "https://www.languagegeek.com/font/OldDODigohweli.zip"
  name "Digohweli Old DO"
  desc "Cherokee typeface with the historical form of the syllable do"
  homepage "https://www.languagegeek.com/font/fontdownload.html"

  font "OldDODigohweli.ttf"

  zap :not_required
end
