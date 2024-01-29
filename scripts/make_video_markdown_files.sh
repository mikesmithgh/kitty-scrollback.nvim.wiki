#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7603ba69-ed31-4e59-a3b6-5b60c6d5e3a1
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/cb99bf43-f8bd-45b4-b024-901c694423bb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/47b9cf31-1269-451f-9a04-7686568bfdb1
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/000d1deb-e4ad-48b2-be23-0bcc4167e017
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8a41cf40-6322-4141-b219-83420e4726e7
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a0b2ba6c-7c5b-4e07-8b6b-4cce69f43cab
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1bc265c0-d830-4239-baa8-dfa61941d36a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/98345693-882c-4388-ba35-dd5ebaa8599f
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/48463f51-e3c3-45aa-aab9-918431931373
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2c3d49ee-d1da-4e50-bf86-73efd83671c9
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/da8ca756-373f-4773-b6c3-bc5cac027afb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a6bf08b0-2230-4cc2-996f-576b52f4cf33
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8f73d47f-5cb5-4f1f-b12d-00037ba7077b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e021dec5-d20f-4faa-b126-20cbb2f39f0b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d88eff6f-dae9-4e81-b916-4ce256688c5b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/eaf2ed2d-891c-4179-a6b0-4f4dec3e2347
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c150dc5a-7c0a-4b03-b7d5-4198ef18ddb4
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e0ceafa5-18b6-404c-9133-aa540b99d244
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/60e0437a-54b5-4a76-b2f3-65ed03e9cb23
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/210e2448-4132-4e53-bdcd-0aafcc77cebb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f300e46a-294e-4c27-b067-d013268e7612
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4166e746-4f10-4d3e-8ccc-05b9586fbdfb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b08b93a5-d999-4a1a-afae-bf3e88db0429
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/52a88b42-24ff-4583-b5a4-95282d5041b0
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b43a90ad-0e7d-4a0a-bb0d-fa9738af881b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2ab0ac23-254d-4f29-9ccd-467f7dd78e3c
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3f8b1d61-fc41-4173-9f86-8bf28b20e20d
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/34ac3245-130a-4170-900f-c95da05fea13
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/af7ed85d-15fe-4d65-b563-8ae98d5a2a68
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/fce868af-27f0-456a-92ad-bbe681bf2c39
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9f42f57d-59ae-44b2-895b-43fa741ea426
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e1b43233-12bd-4974-bbaf-c82b5836a7c8
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d5f1887a-2b10-49e8-b7d9-f7075f6fd59b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/778c485f-f0f0-465e-a634-195f520118c9
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/79d54ec5-e015-46be-9ba8-51feaf574d8a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/58884ab1-0fc5-4b59-b958-d5532da8b877
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/14da5037-72ab-4e1c-839a-816488394fa4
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
