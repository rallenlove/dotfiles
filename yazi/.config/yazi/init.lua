-- git.yazi: status signs in the linemode; folders show their contents' status.
require("git"):setup {
	order = 1500,
}

-- duckdb.yazi: table previews for csv/tsv/parquet/duckdb files (see yazi.toml).
require("duckdb"):setup()
