cask "sqlcl" do
  version "26.3.2.330.1443"
  sha256 "3b808a192e86b1bba07c9d80c7378c555c6150f72cfe65a7ec3403a873e5bf69"

  url "https://download.oracle.com/otn_software/java/sqldeveloper/sqlcl-#{version}.zip"
  name "sqlcl"
  desc "Oracle SQLcl is the modern command-line interface for the Oracle Database"
  homepage "https://www.oracle.com/database/sqldeveloper/technologies/sqlcl/"

  livecheck do
    url "https://www.oracle.com/database/sqldeveloper/technologies/sqlcl/download/"
    regex(/href=.*?sqlcl[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  binary "sqlcl/bin/sql", target: "sqlcl"

  postflight_steps do
    set_permissions "sqlcl", "o+rX"
  end

  zap trash: "~/.sqlcl"

  caveats do
    depends_on_java "11+"
  end
end
