#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1c235c64-d2b7-458a-9cdf-0882b323772a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/31f68784-4215-4cee-9358-194b415d7d7a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/70ee90fb-58fa-4196-a4de-b606b704c328
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c33e9f0e-c396-4ad1-976e-8ced4c121cc9
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0e3f3048-e8f7-4783-8503-6b532ead8595
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/924a50e3-d1cc-4728-9cfc-c61cf21f2d93
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/005abcc9-8582-4561-9b5e-9ebb02f2eb21
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/aa0ab37f-f44a-48eb-be7e-8a53acf37660
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/592d23ab-7cc8-4e7e-a413-533d7bb19dda
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/bbc4841d-89fb-4cdd-9b4e-bc40cf6c36b3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ce726e86-b084-4d34-9138-89067afc3566
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7f7d1df2-97c5-4454-b590-4f0bf6d37c36
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b4556f82-6d3d-42ff-bfcb-7be3dc1df864
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/03d47f0b-57f9-40f0-aad8-11904a5d1a81
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5959d002-9feb-426a-a6c7-7096a1d682dd
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9868faf2-8731-4194-9d7d-b1e3066d7731
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1e2f9575-f4c0-4d05-bf31-eea40949b687
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f95e4eed-77a7-4805-91b6-bd9d89366a4d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ddfc75cf-bd24-43f8-a70f-c538ea0ff69c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3025811d-2d37-4fb9-86fc-1c28d65a1cb0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ba703d19-06dc-4140-b76b-33df40748f70
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e73a64c3-23e9-42d1-bf83-1653d46b74d1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5004f5f4-0f9f-44f8-a905-2e278001b12c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7d04749f-b6ee-4cb7-a51f-f82def6cf3cd
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/dea0b181-b20b-4b5d-901b-99531285a77b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e650ed6f-e9d9-40b1-96b7-102eb9a6ee1b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2d0ec378-93f6-4a2b-a89a-a414fb320768
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/aaf3e918-e50d-4534-a9c9-6cd676abe953
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/bec3eec0-fd04-42c5-9249-4fc63e71ffd1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3fef531f-9fc3-49ad-8ec7-df8058f6167f
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7a532694-b938-4cf1-a3b1-2971b793c129
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3b58657b-b80b-4fd6-ab80-05a0308383c9
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/aec9d8b7-4444-45f8-8a1c-2635e4a4afd9
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6e9ce241-dc7e-463b-842e-1e06ebcca45b
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c76020ff-e46a-4218-b2d8-3d062a05e8c0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c4d0bf23-a5b8-4e55-a3ce-f83429a1eb68
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6b399aab-5349-4484-94f9-96b12e761574
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/79944ddb-ac41-46a4-a615-f28f5b81d374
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
