class Patent < Formula
  desc "A prior-art search for your code ideas — has this dev tool already been shipped?"
  homepage "https://github.com/r14dd/patent"
  version "0.16.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/r14dd/patent/releases/download/v0.16.0/patent-aarch64-apple-darwin.tar.xz"
    sha256 "43c2253ce77960f8705574a4f339183e3607e4cc8a2ce245f01706cbd198b3b6"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/r14dd/patent/releases/download/v0.16.0/patent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f1d25388e14cccac142cc997882ca243f02c2a6d96c98f3dbfa2bd73bae0fefe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/r14dd/patent/releases/download/v0.16.0/patent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c9e7ee2d877e53ca4430e89e0996fd4584bc18db2c480810195bc71577058b70"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "patent"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "patent"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "patent"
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
