class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.7/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "6cd88acedaf6c92c095811ae992bd0bb8042ba6d0b4529724aaf7fde60d502bc"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.7/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "37e526af0a69d9d56b4840e6443e4abc9b0a58e82c979bfeb3d6b6ace3627cb8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.7/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0242e8b6147aab65f825c43c6754a4e2164e0ad1888ffd227eb2888232f0ad1"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.7/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0752afb0c4470699651587c85102dd9b433be99fa563cd53b44e954525f61b6e"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
