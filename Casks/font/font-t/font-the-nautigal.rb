cask "font-the-nautigal" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/thenautigal"
  name "The Nautigal"
  desc "Joined script based on hand lettering for a yacht"
  homepage "https://fonts.google.com/specimen/The+Nautigal"

  font "TheNautigal-Bold.ttf"
  font "TheNautigal-Regular.ttf"

  zap :not_required
end
