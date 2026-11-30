cask "font-junge" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/junge/Junge-Regular.ttf"
  name "Junge"
  desc "Transitional serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Junge"

  font "Junge-Regular.ttf"

  zap :not_required
end
