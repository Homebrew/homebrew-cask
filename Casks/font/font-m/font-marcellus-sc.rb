cask "font-marcellus-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/marcellussc/MarcellusSC-Regular.ttf"
  name "Marcellus SC"
  desc "Serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Marcellus+SC"

  font "MarcellusSC-Regular.ttf"

  zap :not_required
end
