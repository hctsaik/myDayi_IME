# Dayi2 on macOS

Dayi2 shares the Windows character and phrase dictionaries. The Squirrel patch
uses the existing `dayi2` user dictionary and adjusts the reverse lookup
configuration for macOS.

1. Back up the existing `dayi2.schema.yaml`, `dayi2.dict.yaml`, and any
   `dayi2.custom.yaml` in `~/Library/Rime/`.
2. Copy `dayi2.schema.yaml`, `dayi2.dict.yaml`, and `dayi2_phrases.dict.yaml`
   from the repository root into `~/Library/Rime/`.
3. Copy `macos/dayi2.custom.yaml` into `~/Library/Rime/`, or merge its patch
   entries into your existing customization.
4. Redeploy Squirrel and select Dayi2. If Dayi2 is missing from your schema
   list, add `schema: dayi2` to the list in your own `default.custom.yaml`.

Your Rime user directory also holds `dayi2.userdb`, which Squirrel uses to
remember choices. If you have a separate, manually curated
`personal_code_phrases.dict.yaml`, you can add `- personal_code_phrases` under
`import_tables` in your installed `dayi2.dict.yaml` before redeploying. Verify
any intentionally overridden short codes after enabling it.

The source frequencies and their attributions are described in
[SOURCES.md](SOURCES.md). The earlier
[word-level evaluation](phrase_level_evaluation.json) applies to the original
standalone frequency supplement. The
[ranking comparison](../test/ARTICLE_REGRESSION.md) measures the shared table.
