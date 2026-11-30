cask "font-lohit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lohitdevanagari/Lohit-Devanagari.ttf"
  name "Lohit"
  desc "Devanagari typeface from the Fedora Project"
  homepage "https://fonts.google.com/earlyaccess"

  font "Lohit-Devanagari.ttf"

  zap :not_required
end
