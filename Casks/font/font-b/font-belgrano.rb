cask "font-belgrano" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/belgrano/Belgrano-Regular.ttf"
  name "Belgrano"
  desc "Serif typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Belgrano"

  font "Belgrano-Regular.ttf"

  zap :not_required
end
