cask "labplot" do
  arch arm: "arm64", intel: "x86_64"

  on_arm do
    version "3.0.0"
    sha256 "dcdc3cb59fffd5f78531b4b1604df77062dee9b492534e1362202eb72ad2b5e8"
  end
  on_intel do
    version "2.12.1"
    sha256 "61d1bca44121bfdf87252feb76673d8f7719b4597dc16a7434563550371b9711"
  end

  url "https://download.kde.org/stable/labplot/labplot-#{version}-#{arch}.dmg"
  name "LabPlot"
  desc "Data visualization and analysis software"
  homepage "https://labplot.kde.org/"

  livecheck do
    url "https://download.kde.org/stable/labplot/"
    regex(/href=.*?labplot[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
  end

  depends_on macos: :ventura

  app "LabPlot.app"

  uninstall quit: "org.kde.labplot"

  zap trash: [
    "~/Library/Preferences/labplot2rc",
    "~/Library/Preferences/LabPlotrc",
    "~/Library/Preferences/org.kde.UserFeedback.org.kde.labplot*.plist",
    "~/Library/Saved Application State/org.kde.labplot.SavedState",
  ]
end
