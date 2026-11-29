cask "font-gandhi-sans" do
  version :latest
  sha256 :no_check

  url "https://www.fontsquirrel.com/fonts/download/gandhi-sans"
  name "Gandhi Sans"
  desc "Sans serif typeface developed for the Gandhi bookshops"
  homepage "https://www.fontsquirrel.com/fonts/gandhi-sans"

  font "GandhiSans-Bold.otf"
  font "GandhiSans-BoldItalic.otf"
  font "GandhiSans-Italic.otf"
  font "GandhiSans-Regular.otf"

  zap :not_required
end
