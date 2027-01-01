cask "yatt" do
  version "1.2.1"
  sha256 "30617cf3a024d77cfce6bd53b019267abb19cd6985d018b30b7422d9bad9ec09"

  url "https://github.com/panichappens/yet-another-tiny-terminal/releases/download/v#{version}/yatt-#{version}-arm64.dmg"
  name "yatt"
  name "Yet Another Tiny Terminal"
  desc "Terminal with zsh workspaces, split panes and searchable command output"
  homepage "https://panichappens.github.io/yet-another-tiny-terminal/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "yatt.app"
  binary "#{appdir}/yatt.app/Contents/Resources/bin/yatt"

  caveats <<~EOS
    yatt requires Apple silicon and macOS 14.2 or later.
    This build is ad hoc signed and has no Apple notarization.
    macOS may block the first launch. See https://support.apple.com/102445
  EOS
end
