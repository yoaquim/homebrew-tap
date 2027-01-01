cask "covalent" do
  version "1.8.6"
  sha256 "46c1108edf7bedcee2cf77a0c851bb70e50bee0d501b72433512729345831f46"

  url "https://github.com/yoaquim/covalent/releases/download/v#{version}/Covalent_#{version}_aarch64.dmg"
  name "Covalent"
  desc "Native Markdown viewer with math, diagrams, and syntax highlighting"
  homepage "https://github.com/yoaquim/covalent"

  depends_on :macos

  app "Covalent.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Covalent.app"]
  end
end
