#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/24cb5765-a4b2-4434-85bd-751cf79daa06
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/483a0cbb-87f1-461e-8eea-66817a4b0e1e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c221e8de-8bf1-4904-ac17-9a749bd3cded
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0df48e15-e8d3-4bc1-8229-b1990357a1a0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8f2eb87e-2d00-4311-9281-3e12b1c0d55e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2ac27e17-3190-41e0-94c9-5691ee291147
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/48c14955-a3d4-48a6-87f7-978f5391c91d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a025d27b-e97c-4c63-b36a-c57d54262ffd
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c873ff8e-9cde-4b9f-8528-335f03cc58a0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8d812abe-3256-4488-af4a-28cdd10118e0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e64c3818-96f9-400e-ba9c-acdeb894dba5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/93603823-078e-484a-8f39-865892b83e8d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/057bca77-9cba-41b0-aa99-6eabca0aebc3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/397e7293-d7e5-4050-9b75-2545248c6b4e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5b2f07f2-3bd5-47e6-ab28-79f651b92f6e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9298b1d0-2052-4e63-89b6-ca14b355b01c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/22fa803c-bbcc-4cb8-bd5d-6cbbb600f192
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a1a2988b-c594-482a-9c05-929586e87b05
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2fcc3f3b-2641-4db2-af97-fd90e4f3d53a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8ab0b6db-d13c-425d-9d11-dd1edbdbc5df
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7c53a254-1075-48ac-847b-d5cea1ce06d6
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2291f84e-041f-430d-91f5-6927021730ea
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ce2f10f3-2605-4cc5-947e-59224fdd29ff
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1894e7f7-0cbc-492b-8c0d-cb25cd1c544e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3edbcd3f-3277-4962-b66a-864284eac82d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d7bcd5e1-8e0c-4495-8762-aeecbc93351a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/48f0d4f3-5be9-4667-9cfd-f7e2cecf85ef
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/52298180-d19c-4120-95be-c7c2d9f8a032
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a4a95615-cd13-4679-8546-0f2534dc19cb
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d78b9edb-f749-4ff0-bf10-43996dcde6d4
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d8fae600-e799-4eae-8998-10777081a08e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f34c053d-e8e5-499a-ac33-0d4d19d9af4c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f3aceae6-e4a0-450f-9d4d-8baa5b978b84
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ce62f823-d96a-4c59-bb7f-6ab3fee4dfe5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1008824a-d761-4866-8adf-20a51b2159d3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2b79473d-5fbc-4ea4-a38c-90f35d69b6ad
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/191894b4-ba07-427e-8319-61fd9430d84f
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
