cask "font-lohit-bengali" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lohitbengali/Lohit-Bengali.ttf"
  name "Lohit Bengali"
  desc "Bengali typeface from the Fedora Project"
  homepage "https://fonts.google.com/specimen/Lohit+Bengali"

  font "Lohit-Bengali.ttf"

  zap :not_required
end
