# Made by packaging/homebrew/make_formula.py in https://github.com/amadrafi/FastQubes: change it there.
class Fastqubes < Formula
  desc "Speedcubing timer that reads your solves with a webcam"
  homepage "https://github.com/amadrafi/FastQubes"
  url "https://github.com/amadrafi/FastQubes/releases/download/v0.2.0/FastQubes-0.2.0.tar.xz", using: :nounzip
  version "0.2.0"
  sha256 "4b516a722d72a4261cb3eaeb433842bfa9b5f5aee98bf514169680c55bd511a6"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://github.com/amadrafi/FastQubes/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e04591c689e1d701d7051c35eb68c703ae72eae60bda8a39119334f8baa619ac"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install Dir["*.tar.xz"].fetch(0) => "FastQubes.tar.xz"
    script = <<~'SH'
      #!/bin/bash
      # The `fastqubes` command: puts the app that Homebrew brought into ~/Applications (Homebrew itself
      # may not), the first time and after an upgrade, and opens it. With arguments it runs the engine
      # itself (fastqubes --help).
      set -euo pipefail
      version=@VERSION@
      archive=@ARCHIVE@
      folder=${FASTQUBES_APPLICATIONS:-$HOME/Applications}
      app=$folder/FastQubes.app
      id=dev.amadrafi.fastqubes

      of() { /usr/bin/plutil -extract "$1" raw "$app/Contents/Info.plist" 2>/dev/null || true; }

      if [ -e "$app" ] && [ "$(of CFBundleIdentifier)" != "$id" ]; then
        echo "$app is not FastQubes: move it away and run fastqubes again." >&2
        exit 1
      fi
      if [ "$(of CFBundleShortVersionString)" != "$version" ]; then
        if /usr/bin/pgrep -qf "$app/Contents/MacOS/FastQubes"; then
          echo "FastQubes is open: quit it and run fastqubes again to update it to $version." >&2
          exit 1
        fi
        echo "Putting FastQubes $version into $folder ..."
        mkdir -p "$folder"
        new=$(mktemp -d "$folder/.fastqubes.XXXXXX") # beside it: then the last step is a rename
        trap 'rm -rf "$new"' EXIT
        /usr/bin/tar -xf "$archive" -C "$new" FastQubes.app
        rm -rf "$app"
        mv "$new/FastQubes.app" "$app"
      fi
      if [ $# -gt 0 ]; then
        rm -rf "${new:-}"
        export FASTQUBES_MODELS=$app/Contents/Resources/models
        exec "$app/Contents/Resources/engine/bin/python3" -I -B -m mlcube.web.main "$@"
      fi
      /usr/bin/open "$app"
    SH
    archive = (opt_libexec/"FastQubes.tar.xz").to_s
    (bin/"fastqubes").write script.sub("@VERSION@", version.to_s).sub("@ARCHIVE@", archive)
    chmod 0755, bin/"fastqubes"
  end

  def caveats
    <<~EOS
      Open the app with:
        fastqubes
      The first time this puts FastQubes into ~/Applications; after that it also opens from
      Spotlight and the Dock. Run it again after an upgrade. macOS asks once for the camera.

      Solves and their videos are kept in:
        ~/Library/Application Support/FastQubes
      To remove the app itself, move ~/Applications/FastQubes.app to the Trash.
    EOS
  end

  test do
    ENV["FASTQUBES_APPLICATIONS"] = testpath/"Applications"
    assert_match "Cube timer", shell_output("#{bin}/fastqubes --help")
    assert_path_exists testpath/"Applications/FastQubes.app/Contents/MacOS/FastQubes"
  end
end
