cask "font-merge-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mergeone/MergeOne-Regular.ttf"
  name "Merge One"
  desc "Light sans serif with rounded terminals and wide letterforms"
  homepage "https://fonts.google.com/specimen/Merge+One"

  font "MergeOne-Regular.ttf"

  zap :not_required
end
