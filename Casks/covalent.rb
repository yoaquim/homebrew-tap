cask "covalent" do
  version "1.8.7"
  sha256 "090d22e459f7f00f00c9a95b330b30bf55886f0ee5ecbb6b35a520ae8a34025d"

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
