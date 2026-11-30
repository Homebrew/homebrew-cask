cask "font-joti-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jotione/JotiOne-Regular.ttf"
  name "Joti One"
  desc "Display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Joti+One"

  font "JotiOne-Regular.ttf"

  zap :not_required
end
