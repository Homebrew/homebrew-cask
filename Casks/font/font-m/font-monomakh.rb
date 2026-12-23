cask "font-monomakh" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monomakh/Monomakh-Regular.ttf"
  name "Monomakh"
  desc "Typeface for Church Slavonic text in a historical Cyrillic style"
  homepage "https://fonts.google.com/specimen/Monomakh"

  font "Monomakh-Regular.ttf"

  zap :not_required
end
