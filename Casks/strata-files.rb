cask "strata-files" do
  version "0.9.0"
  sha256 "7aaf6038233c73ceff973c82cd1a87f3f1b097f9dc530308ca91f25690bf7720"

  url "https://github.com/cristipufu/strata-files/releases/download/v#{version}/Strata.dmg"
  name "Strata Files"
  desc "Native file manager with instant search, disk usage and dual panes"
  homepage "https://stratafiles.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Strata Files.app"
  binary "#{appdir}/Strata Files.app/Contents/Helpers/stratafiles"
end
