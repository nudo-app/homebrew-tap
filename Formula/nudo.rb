class Nudo < Formula
  desc "Task management for people, agents and software factories: a CLI, a terminal UI and a self-hosted server."
  homepage "https://github.com/nudo-app/nudo"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "75768cff81d2086eb494413000dd9bc5e227eecfeadd026b7748ac28ba72435e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "cadd248777ec548b49305dfc1fa2da238ddda79dda1127bbd40d315aaf98a171"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "461b1d820a5453b12dce0004e521e3bd3d97984fdbdeca966c2c3d01e950ff32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e8725b1c59974596d2d433a909337ac2fb8ce351b9483c276daf2c758a4afec4"
    end
  end
  license "AGPL-3.0-or-later"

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
      bin.install "nudo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudo"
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
