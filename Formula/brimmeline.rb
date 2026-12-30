class Brimmeline < Formula
  desc "Cognitive warm-up tool for the terminal"
  homepage "https://brimmeline.com"
  url "https://github.com/brimmeline/brimmeline/releases/download/v0.5.4/brimmeline-cli-v0.5.4.zip"
  sha256 "4b85844fa7971d6d8b4ce72c155415e7ffe4e5eb8055adee0fc0e8e1f3d647c4"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "brimmeline.mjs", "glove-dat.bin"
    prefix.install "LICENSE", "READING_CREDITS.md"
    (bin/"brimmeline").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/brimmeline.mjs" "$@"
    SH
    chmod 0755, bin/"brimmeline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brimmeline --version")
    assert_match "brimmeline #{version}", shell_output("#{bin}/brimmeline --help")
    assert_match "preset 0", shell_output("#{bin}/brimmeline --plate-demo=0 --no-color")
  end
end
