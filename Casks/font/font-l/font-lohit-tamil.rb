cask "font-lohit-tamil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lohittamil/Lohit-Tamil.ttf"
  name "Lohit Tamil"
  desc "Tamil typeface from the Fedora Project"
  homepage "https://fonts.google.com/specimen/Lohit+Tamil"

  font "Lohit-Tamil.ttf"

  zap :not_required
end
