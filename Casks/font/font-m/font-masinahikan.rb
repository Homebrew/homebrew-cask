cask "font-masinahikan" do
  version :latest
  sha256 :no_check

  url "https://www.languagegeek.com/font/Masinahikan.zip"
  name "Masinahikan"
  desc "Typeface for Canadian Aboriginal syllabics"
  homepage "https://www.languagegeek.com/font/fontdownload.html"

  font "Masinahikan_h.ttf"
  font "Masinahikan_h_Bold.ttf"
  font "Masinahikan_h_Semi.ttf"

  zap :not_required
end
