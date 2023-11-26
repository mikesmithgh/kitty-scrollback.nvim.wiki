#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a271bd83-1018-42bd-8bb4-118c69252ff3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6b0b4f9b-7aab-4c1c-9de7-476154ad7099
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3b428f5e-760c-43e4-a604-8767f8c5e223
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f0dba2cf-15a5-44fe-ae99-c5dbb5f8e15b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/cbd76c40-ce56-48f0-8b72-91a7a5615ff2
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6afef2ab-86a3-400c-aaf2-60f3a9013201
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d48cf6c4-c41e-4610-9d4d-f55ba3332bc1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/827d5559-4093-4a19-9a2a-60180faa2d2e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/41c975ca-6f02-47ac-a7f9-c3b67ac2a09f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/131e5131-5417-42f3-9679-42b31d630ad6
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a181702e-ed6e-413a-8a91-59d450b7a98c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1f1c93d8-e480-46dc-9fce-64efc6718a7f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e92b48f7-a9ad-4632-a5a6-60c449ae1bca
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7e4e164a-f9fb-4a67-a978-88b303b7a3e7
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d37719e1-5099-437a-b479-16ddbf8e9274
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7806a6c7-ce35-4111-b990-5df5ce9af143
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/bd5c9508-c102-447d-be54-b78c6c4dea34
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b897f7c8-61c6-4560-aa02-8e83e9ff3f8c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ae26333d-31a3-4df6-8a0f-f6c47497ce0a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/34fa1055-3fc4-4cff-a17f-ba004b262150
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4d3fafee-b998-4261-94ca-cc5bf04ee6c5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6dcb8108-69a2-4ed3-8d82-be002e92932e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/310fd046-88dd-422a-a26f-926ea4fd0c61
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/27aed9a1-ea77-4e6f-a9cb-e067ada74bda
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/803f2573-f1a7-469c-8d69-f310b3fa3dc4
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d96c2ccf-3c53-4be3-8d32-45148ccb3c4c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6a0538fe-d99c-45de-bdf5-6976c6c03383
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a01cb545-93aa-48b2-8f9e-32952f843c72
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5bc096fd-c877-4167-8338-ffc89c465d61
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a6e6d63e-c3d5-4c42-9b2a-ba5b36f3e248
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/cc7ce3f5-a524-4e92-b16e-3e7ccea24481
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c61ae400-01eb-4645-9272-95637bac90c7
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3a3cdc08-ae80-4ba9-a977-a48d3ebe3b77
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/283bad34-1d83-4061-92f1-50c66dadc2b8
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c2960cb6-795e-49fe-bd65-cf1ae06b33f7
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b2f1de26-84df-4f04-b669-cca9b5c98ab8
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/86242543-ce6c-4e85-8c07-8518d8280d5e
)

idx=0

for mov in "${movs[@]}"; do
	mdfile="videos/$mov.md"
	{
		echo "<p align='center'><b>$mov</b></p>"
		echo ""
		echo "${uploaded_movs[$idx]}"
		echo ""
		echo ""
	} >"$mdfile"
	idx=$((idx + 1))
done
