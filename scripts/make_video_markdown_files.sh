#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/28dcfb0d-a0c0-47c3-a0c0-0280b9217bfc
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/fd56d351-6078-4f2c-a453-966274d8656a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a68129ba-788c-45c5-8743-7860529d06d5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5e32bcf7-c7b2-4062-a665-565aa5aced2b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/aaa4ef4f-a515-4041-b6aa-f21e8cb814aa
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2db0fafe-9e92-49a9-aa67-247d410d8111
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ec1c22f4-8575-4de9-be09-bd3614740fcf
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e81818ba-fa73-4e06-82af-030c5ae0e8b3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6a331dce-bd3a-4a82-9c6d-c8bced723141
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ad72f54c-bb31-4db0-89db-914f4e6a1016
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d48efc75-e421-4351-806e-0e085332f79c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4c60b05e-c113-4a10-9bbf-3c1846acd307
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2ab60272-4d84-4ba0-bac1-cb5fd2ff4d09
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/802a1e91-3655-4045-89f7-2f609d280bf4
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ed418111-ad6b-42f4-9e59-a2ad2abd1669
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e7bf3d13-24cb-4239-8db7-04efb233289a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6bd11635-d127-43ce-b29c-a5cb313ad193
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1918be2f-7b0e-4633-9635-ad8e1a405244
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4a7f4984-aa94-4061-9a71-c3d468789a17
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/576b0e2a-7cec-459a-a999-53fc7267e266
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/645f90b1-aa20-4cf2-b160-0b812b93447f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/bdb1729a-2af0-4293-8009-b1bd24042ab1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/eec67fea-9789-4506-b319-d40fcf2050d1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9bca1034-05a9-42ba-834b-3c67877a7d45
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6c981cd5-10ea-4778-b7c8-5baaaad7f8f5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9c485251-e965-435a-952c-6f69443f243b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/eaa8c811-699d-426a-8770-23447b64e722
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/48389be2-1774-4c17-a036-0cf927031775
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c30d059d-0e66-4281-b331-57efc2d70651
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a001f95c-d702-4b9d-a2a5-1084e3cc33b6
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/cb35caf0-c732-4251-a1e2-9f36886dec2b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f80ef70b-d04a-4b8d-bbbd-206a3f4f9aed
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/70ae0a8d-a793-4dcd-a62d-f59fc430727c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c5c6c5ff-fe53-40eb-9eab-5a1ae9c63a0a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d0889778-e747-4b6f-8530-8fec40489bd4
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/182c11b2-2e03-47d3-bc9e-892aad0be547
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6ac35da8-42d8-498a-86ad-797ac99752f7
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
