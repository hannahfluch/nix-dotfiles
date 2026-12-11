# FIXME: drop once angr supports pycparser >= 3.12 upstream (its CParser.parse shim passes the lexer instead of lexer.token)
python-self: python-super: {
  angr = python-super.angr.overridePythonAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace angr/sim_type.py \
        --replace-fail "_TokenStream(self.clex)" "_TokenStream(self.clex.token)"
    '';
  });
}
