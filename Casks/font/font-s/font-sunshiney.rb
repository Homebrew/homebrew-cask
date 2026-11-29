cask "font-sunshiney" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/sunshiney/Sunshiney-Regular.ttf"
  name "Sunshiney"
  desc "Script font"
  homepage "https://fonts.google.com/specimen/Sunshiney"

  font "Sunshiney-Regular.ttf"

  zap :not_required
end
