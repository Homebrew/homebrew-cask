cask "font-chokokutai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chokokutai/Chokokutai-Regular.ttf"
  name "Chokokutai"
  desc "Display typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Chokokutai"

  font "Chokokutai-Regular.ttf"

  zap :not_required
end
