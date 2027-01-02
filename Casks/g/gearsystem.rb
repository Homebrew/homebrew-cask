cask "gearsystem" do
  arch arm: "arm64", intel: "intel"

  sha256 arm:   "b6bd66e971649d5d7c6227e997880a4c6732ad0fcd472ec20076eb4802e3d40f",
         intel: "9d89dee1cbd1ae11e6988b64363966227bfac448a311cc33aeb2e7a4e490ff07"

  on_arm do
    version "3.9.29"
  end
  on_intel do
    version "3.9.28"
  end

  url "https://github.com/drhelius/Gearsystem/releases/download/#{version}/Gearsystem-#{version}-desktop-macos-#{arch}.zip"
  name "Gearsystem"
  desc "Sega Master System, Game Gear and SG-1000 emulator"
  homepage "https://github.com/drhelius/Gearsystem"

  livecheck do
    url :url
    regex(/Gearsystem-(\d+(?:\.\d+)+)-desktop-macos-#{arch}\.zip/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["assets"].lazy.map do |asset|
          asset["name"].match(regex)
        end.find(&:itself)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on :macos
  container nested: "Gearsystem.app.zip"

  app "Gearsystem.app"

  uninstall quit: "com.drhelius.Gearsystem"

  zap trash: "~/Library/Saved Application State/me.ignaciosanchez.Gearsystem.savedState"
end
