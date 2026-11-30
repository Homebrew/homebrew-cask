cask "font-festive" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/festive/Festive-Regular.ttf"
  name "Festive"
  desc "Display script with ornamental dingbats"
  homepage "https://fonts.google.com/specimen/Festive"

  font "Festive-Regular.ttf"

  zap :not_required
end
