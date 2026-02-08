Provides a `/recipeelr` command that rips out ALL recipes into `<world_path>/recipeelr.json`. Currently only works with `unified_inventory` mod which was the reason this was made. This was made mostly for data analysis fun.

```jsonc
[
    [
        "mymod:input_item",
        "process_name",
        "mymod:output_item"
    ]
    // and repeat...
]
```

- Source code license: MIT

<!--
### Unlikely to finish to-dos
- Support i3.
- Support other games:
  - games that use only the built-in crafting grid system.
  - NodeCore
  - Age of Mending
  - Mineclonia + Voxelibre
-->