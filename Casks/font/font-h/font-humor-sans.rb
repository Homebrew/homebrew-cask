cask "font-humor-sans" do
  version "1.0"
  sha256 "2ded6a27448c9ed30aaff177744e2bcf1e52e0aab018b2a8be64565df633318f"

  url "http://antiyawn.com/uploads/Humor-Sans-#{version}.ttf"
  name "Humor Sans"
  desc "Hand-lettered typeface inspired by the xkcd webcomic"
  homepage "https://xkcdsucks.blogspot.com.au/2009/03/xkcdsucks-is-proud-to-present-humor.html"

  # Artifact not available over HTTPS
  disable! date: "2025-12-23", because: :no_longer_meets_criteria

  font "Humor-Sans-#{version}.ttf"

  zap :not_required
end
