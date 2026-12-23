cask "font-souliyo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/souliyo/Souliyo-Regular.ttf"
  name "Souliyo"
  desc "Unicode typeface for the Lao language"
  homepage "https://fonts.google.com/earlyaccess"

  font "Souliyo-Regular.ttf"

  zap :not_required
end
