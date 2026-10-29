class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.4/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "8b9de8f084d0108b3849b4e70b1cb56fd760a0bc21f763faebc319b836e96868"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.4/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "436136138bfa8540d0db8797f85338023f1d58c50f31af1a4fbf068601a62b45"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.4/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd91de4d8be34aff47b8c98a41cefedcbeae75413c76ca54371d310901de8f96"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.4/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "061d7da9b5924bf7e4fd7ad5fcb2df064181fac54cf8c4bdc02ec2b707e9720e"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "op"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
