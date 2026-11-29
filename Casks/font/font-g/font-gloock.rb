cask "font-gloock" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gloock/Gloock-Regular.ttf"
  name "Gloock"
  desc "Transitional serif typeface by Duarte Pinto"
  homepage "https://fonts.google.com/specimen/Gloock"

  font "Gloock-Regular.ttf"

  zap :not_required
end
