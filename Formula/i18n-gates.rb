# Written by the release workflow of https://github.com/bakissalabs/i18n-gates: do not edit.
class I18nGates < Formula
  include Language::Python::Virtualenv

  desc "Catch broken translations before your users do"
  homepage "https://github.com/bakissalabs/i18n-gates"
  url "https://files.pythonhosted.org/packages/d2/f1/822aefa284d0a62fc00d3ca84eba9988f287411494c2bd01fef6841cb085/i18n_gates-1.0.0.tar.gz"
  sha256 "c775d96154a037eee663fdb1cdc9f5b2e70d576fbfd34f14b5159069637157b0"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/i18n-gates --version")
    assert_match "few", shell_output("#{bin}/i18n-gates plurals pl")
  end
end
