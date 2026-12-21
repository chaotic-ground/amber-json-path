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

Paths can use `.`, `.key`, `.["any key"]`, `[0]` and `[-1]`, chained.

Use at your own risk.

## Functions

This list is generated from the doc comments by `scripts/docs.sh`, which runs `amber docs`.

<!-- docs start -->

### `json_path`

```ab
pub fun json_path(path: Text): Text?
```

Parses a jq-style `path` such as `.items[0].name` into a JSON array of keys and indexes.
Fails on syntax the path grammar does not cover, such as `[]`, `..` or filters.

<!-- docs end -->

## License

[MPL-2.0](LICENSE)
