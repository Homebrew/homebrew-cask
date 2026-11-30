cask "font-style-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stylescript/StyleScript-Regular.ttf"
  name "Style Script"
  desc "Upright script inspired by mid-century advertising lettering"
  homepage "https://fonts.google.com/specimen/Style+Script"

  font "StyleScript-Regular.ttf"

  zap :not_required
end
