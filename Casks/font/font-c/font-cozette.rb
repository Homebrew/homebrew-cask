cask "font-cozette" do
  version "3.0.0"
  sha256 "dfea135b8d5438c653b53d6140ddfa65593409b584473c4db336bcb733267222"

  url "https://github.com/the-moonwitch/Cozette/releases/download/v.#{version}/CozetteFonts-v-#{version.dots_to_hyphens}.zip"
  name "Cozette"
  desc "Monospaced bitmap typeface for programming"
  homepage "https://github.com/the-moonwitch/Cozette"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "CozetteFonts/CozetteVector.otf"
  font "CozetteFonts/CozetteVectorBold.otf"

  zap :not_required
end
