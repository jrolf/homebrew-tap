class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/fa/37/0944259aed184a6d9e463d792d6bf189ac96e141d2eec776dcd1e4839ffe/hotfix_coder-0.18.1.tar.gz"
  sha256 "e38a744ffd93815bec14779a3d4a3aebbc4709318bc342e6d9be6ca9349f4a05"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
    tool_python = libexec/"hotfix-coder/bin/python"
    system "uv", "pip", "install", "--python", tool_python, "tzdata"
  end

  test do
    assert_match "0.18.1", shell_output("#{bin}/hotfix --version")
  end
end
