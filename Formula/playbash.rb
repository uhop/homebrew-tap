class Playbash < Formula
  desc "Run bash playbooks on many hosts over SSH"
  homepage "https://github.com/uhop/playbash"
  url "https://registry.npmjs.org/playbash/-/playbash-4.0.0.tgz"
  sha256 "69dc274770bae6a804ff4c5349f9c217f414063da4f137c5540e75c615182fd5"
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
