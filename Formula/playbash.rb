class Playbash < Formula
  desc "Run bash playbooks on many hosts over SSH"
  homepage "https://github.com/uhop/playbash"
  url "https://registry.npmjs.org/playbash/-/playbash-4.2.0.tgz"
  sha256 "7606d34dfe8e49e7af710b0b55d1860246dfb203a529db26df66369994505e30"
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
