class Pptforge < Formula
  desc "PowerPoint as code: create editable .pptx presentations from a script"
  homepage "https://gyan-sharma.github.io/pptforge/"
  url "https://registry.npmjs.org/pptforge/-/pptforge-1.3.1.tgz"
  sha256 "ff4764520deb70befe1ebe45ab62618ee5810baad5038b4508d440ee86a7b1b9"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pptforge --version")

    (testpath/"deck.cjs").write <<~JS
      const PPTForge = require('pptforge')
      const pptx = new PPTForge()
      pptx.addSlide().addText('Hello', { x: 1, y: 1, w: 8, h: 1 })
      pptx.writeFile({ fileName: 'deck.pptx' })
    JS
    system bin/"pptforge", "build", "deck.cjs"
    assert_path_exists testpath/"deck.pptx"
  end
end
