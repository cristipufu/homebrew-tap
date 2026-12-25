cask "strata-files" do
  version "0.9.2"
  sha256 "34f8b427d7d21917a9012d0ef2e65f3d04b48044dae578122b77fc59de64d558"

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
