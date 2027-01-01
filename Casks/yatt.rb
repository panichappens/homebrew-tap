cask "yatt" do
  version "1.2.0"
  sha256 "17cdefcd3243bcab0984e0a435217fb4da9312ca1ff3dc8d29692028aec7189d"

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
