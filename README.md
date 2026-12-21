# amber-json-path

A parser for jq-style paths such as `.items[0].name`, for [Amber](https://amber-lang.com), split out of
[ambeson](https://github.com/chaotic-ground/ambeson).

## Usage

Add it to your `Jura.toml` and run `jura install` ([Jura](https://github.com/chaotic-ground/jura)):

```toml
[dependencies]
"github.com/chaotic-ground/amber-json-path" = "main"
```

```ab
import { json_path } from "github.com/chaotic-ground/amber-json-path/path.ab"

main {
    echo(trust json_path(".items[0].name"))  // ["items",0,"name"]
}
```

`json_path(path)` returns the path as a JSON array of keys (JSON strings) and indexes.
It accepts `.`, `.key`, `.["any key"]`, `[0]` and `[-1]`, chained, and fails on anything else,
such as `[]`, `..` or filters.

Use at your own risk.

## License

[MPL-2.0](LICENSE)
