cask "font-rocknroll-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rocknrollone/RocknRollOne-Regular.ttf"
  name "RocknRoll One"
  desc "Grotesque sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/RocknRoll+One"

  font "RocknRollOne-Regular.ttf"

  zap :not_required
end
