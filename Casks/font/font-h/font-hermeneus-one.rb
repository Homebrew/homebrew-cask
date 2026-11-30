cask "font-hermeneus-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hermeneusone/HermeneusOne-Regular.ttf"
  name "Hermeneus One"
  desc "Display typeface inspired by hand-painted lettering"
  homepage "https://fonts.google.com/specimen/Hermeneus+One"

  font "HermeneusOne-Regular.ttf"

  zap :not_required
end
