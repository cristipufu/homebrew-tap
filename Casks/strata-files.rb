cask "strata-files" do
  version "0.9.1"
  sha256 "8b1e952b4f943423528e90cd8833d08159640f5de4e6754ce559e7abbff1679a"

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
