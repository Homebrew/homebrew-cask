cask "font-freeman" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/freeman/Freeman-Regular.ttf"
  name "Freeman"
  desc "Grotesque sans serif display typeface"
  homepage "https://fonts.google.com/specimen/Freeman"

  font "Freeman-Regular.ttf"

  zap :not_required
end
