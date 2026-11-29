cask "font-epilogue" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/epilogue"
  name "Epilogue"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Epilogue"

  font "Epilogue-Italic[wght].ttf"
  font "Epilogue[wght].ttf"

  zap :not_required
end
