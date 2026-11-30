cask "font-allison" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/allison/Allison-Regular.ttf"
  name "Allison"
  desc "Handwriting typeface with flat-pen lowercase and brush capitals"
  homepage "https://fonts.google.com/specimen/Allison"

  font "Allison-Regular.ttf"

  zap :not_required
end
