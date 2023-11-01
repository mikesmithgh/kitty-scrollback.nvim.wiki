#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d5881222-bcd3-47eb-89e4-07e4cffd848b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8abe3858-b301-4361-8876-8f62eebe9ce2
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7ff1c77e-15c5-4998-a64d-97e0a88368ec
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f922e208-36a4-4dbe-9a61-35d90c71bd0f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c5c539a5-9d33-4711-b5e7-e74ad42a2e87
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9bc0b683-fe79-46ad-9a96-06d02b2268d5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f66b0079-f421-46cc-aa4f-b018496409d5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f8daced5-f72d-48b8-9a4e-cd1293ac23dd
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0747b587-2489-477b-89d8-52531df7d1db
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6a6b0143-08ff-46fd-8bc3-014e0bc07326
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f4cc250d-a4e8-4a7b-b1b2-f33e324039fe
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9dfa946a-e7df-4c50-b349-ee8f22256d75
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d2e88788-a8f6-4441-beae-d2f1ba52b4b2
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e919991f-cfc0-4233-9bdb-dd2bd6fec345
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0c6143ae-dd63-4fa2-99c0-2569459d553f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/52d7ef4f-cb4e-4c92-bc5e-624f7d41bd69
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/75f007d3-9458-45ed-b813-c04ef8e6fa3c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/fe887f1b-0f37-4ad3-a46f-677df3f38b79
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b5a6ec75-f640-45a6-95ef-db52d4f411fc
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/18e77d6a-2173-4c39-b916-b4584b2e3010
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8c5e7c5d-ddbe-4891-9ccf-432ea6f1ff11
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3d585640-53f3-412b-8050-70d61a4a189c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d627ad65-d9be-47f4-9a14-5659c8021dd1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/12aa5ff0-f450-4816-b505-4724ad5f3e85
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/be1bdaf0-65b2-4c93-aa40-bde1dd1e85a3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/afccc281-e12b-45ac-a55e-574e73de6557
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/10b1f36d-48d6-4c29-8a6d-b20d49be007c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d8c3fa8d-6c1f-4f98-ae1b-84da6a7adaac
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9caf46e8-9320-433b-a46b-29fe611318ab
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/742dfa81-8ba0-4044-8d18-2886a13e0b15
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e6b93a50-7d9d-4dc0-89c9-e147adca7e67
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/910ed249-2b0b-401b-9abf-8be86b5157a8
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5638d230-d15e-4efc-a7f3-f9a17b3fed28
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4a02e8be-346a-45e4-814f-b63357b72560
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e15da838-8a07-4633-ab46-8792e3032c68
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e3ae5e83-e62b-4441-b678-19808156dde1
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
