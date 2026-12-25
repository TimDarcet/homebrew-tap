class Tanat < Formula
  desc "High-quality caffeination: keep a Mac awake, lid closed included"
  homepage "https://github.com/timdarcet/tanat"
  url "https://github.com/timdarcet/tanat/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "728980f24ccbeb9e7c39a134ee88407c5268f704c67d78719e2af63edb53ca55"
  license "MIT"

  depends_on :macos

  def install
    system ENV.cc, "-O2", "-fobjc-arc", "-framework", "Cocoa", "-framework", "IOKit", "-o", "tanat", "tanat.m"
    bin.install "tanat"
  end

  service do
    run [opt_bin/"tanat", "--bar"]
    run_at_load true
  end

  test do
    system bin/"tanat", "true"
  end
end
