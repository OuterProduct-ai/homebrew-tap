class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.10/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "4c78a02c01cd198cf14d269af2cdfed13308a55222bc270bd425a34314055df5"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.10/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "2a535ae312692cf2e386c7c8cdce1b2f78320b1f999aae618ea258c20d15a177"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.10/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e254ce002e3a0cc52f6baf48cf18f1e3c7cb4008c35ae6773f967c5c94c8aa8"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.10/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a55980240d9bd4b80d6035b75ca8b6628b958c3e376788ad8eec8539be2e8ca"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
