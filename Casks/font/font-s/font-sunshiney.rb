cask "font-sunshiney" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/sunshiney/Sunshiney-Regular.ttf"
  name "Sunshiney"
  desc "Handwritten typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Sunshiney"

  font "Sunshiney-Regular.ttf"

  zap :not_required
end
