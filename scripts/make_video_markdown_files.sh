#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/68b6bcce-4ae2-418b-a153-6e9c799a358a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c3c8f9b4-379c-47a7-9c7c-3459779d112c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a00f037e-320a-4bf9-bd3a-2c22bd47d4b5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4f3fb545-62cf-409e-9af6-fa4488a01b39
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2eba3987-986b-41c4-9bb3-df1ded4ac0b5
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6f3bd005-037c-4f8d-8941-6dae1f771629
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/070357c9-2f9c-407a-bda2-b5be4cdcd18a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/42baa2bc-f58b-4d67-b8e9-dd64d4f52a6d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3bafd656-66d5-4bae-97b9-48ec6c110c1d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9c50d093-9f4a-44fc-a71e-e812c596911c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e23cb7c8-27ef-484c-90c3-9ab5e43e2016
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/006fd7bb-ea8b-418c-99e4-1eb25b6334b3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4728b89c-52fd-4638-a9a2-fff9513cc5cc
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8013e069-e38e-484e-947b-d06ffa5c1839
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b8b179ed-90b5-4b35-aec4-e831477b3190
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f970b98f-3116-4ab3-886f-d5b86307f243
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ba23a4e6-81f9-4742-a4f1-008cfc138881
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/dc189593-7f14-4b3a-bbe8-8788e0082b06
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/dd3cc398-7b15-4eaf-9363-fe4e9e92e2d1
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e7c60c42-2c5e-4aaf-9d1e-1b171ce0162e
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/70d7f297-dd74-45fe-b850-f411b401c48d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/388c7fb6-5227-40bf-9939-1ad139415afe
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/338aea8e-37e7-4aca-9cf3-44298b2916e0
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b5d3d63d-c4c3-4e39-a266-957db19bb56d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3b87a6e0-f23b-4a90-826d-c108bb4f9c98
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/21e84e40-55d6-47bd-8d9d-33b519ea907c
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/6f48214e-7367-4991-bfff-97c18ef02a0a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/85931ab9-558b-4a52-99e4-87c5b79cca94
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7fbfca1b-3696-47bb-a448-16bbfe200ad3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/224af0cb-2460-47dd-b0e4-af4d77ec1d2d
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/89da08a5-12d9-4189-900d-94adbd23dbb2
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b542e44e-5e92-4b9c-a28c-5c51d2579e6a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/244de7b9-5c43-4bb9-bf41-144a956fad9a
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d3176201-7e2e-4553-9be8-3417b5110140
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e67c75c9-e0bd-41c6-9d40-8a539e9179e3
	https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/29664a56-704d-4c46-bf98-f734c2a0db17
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
