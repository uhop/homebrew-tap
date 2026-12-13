class Playbash < Formula
  desc "Run bash playbooks on many hosts over SSH"
  homepage "https://github.com/uhop/playbash"
  url "https://registry.npmjs.org/playbash/-/playbash-4.1.0.tgz"
  sha256 "b592bc6e0c8b7356e71ec51997ebddb472c050983b71fc77f9e7a7da14cecc8f"
  license "BSD-3-Clause"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playbash --version")
    libs = shell_output("#{bin}/playbash --libs").strip
    assert_path_exists "#{libs}/playbash.sh"
  end
end
