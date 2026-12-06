cask "font-poor-story" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/poorstory/PoorStory-Regular.ttf"
  name "Poor Story"
  desc "Display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Poor+Story"

  font "PoorStory-Regular.ttf"

  zap :not_required
end
