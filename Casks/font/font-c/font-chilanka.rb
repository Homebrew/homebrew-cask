cask "font-chilanka" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chilanka/Chilanka-Regular.ttf"
  name "Chilanka"
  desc "Handwritten typeface for Malayalam and Latin"
  homepage "https://fonts.google.com/specimen/Chilanka"

  font "Chilanka-Regular.ttf"

  zap :not_required
end
