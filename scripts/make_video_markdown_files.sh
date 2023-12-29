#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0b1ac5bf-cd32-4725-852b-0ccfc3f22734
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d5dc222d-114c-4e0b-8b31-37e9e5d68c49
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/066653a9-fc5e-4889-a221-2135f8fe96f5
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/dc30b542-0704-4843-a302-a63da1cd6ef1
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/985acfb0-5bbb-4e8e-931a-4c97bae7cecb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d897caab-5230-4f5a-8b02-ac0a91b08436
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a8f54f6c-5b6e-49d0-ab05-343cb494bc9f
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3eb93523-c88c-4259-8366-2dd089e646d0
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/9c0e31fb-eb0b-4772-bd69-3d55a6d164cf
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5b160efd-82fe-4896-921e-91e91972f5cc
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ae31a6e7-d434-4a94-bc15-166ee02bb989
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0a844c65-a91a-418d-8f9a-f4cf18644af0
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f74240e6-ba61-4efe-978f-914a487cd0d2
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7b651ac4-e903-4a9e-a748-60c98545caba
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5a6ccb83-8e16-452c-93ca-b4fc0a04c2a1
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a24a4228-559d-4758-a2e1-eb53de4fa5aa
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/3f41b356-6329-406b-bf6d-03aa7482fe65
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7ab987cc-6bbe-416a-b4cd-19bf2e56ed01
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/77750efe-0083-45d2-98e6-ce86f5e6f439
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e908ca1b-439d-4219-9aa3-4c5b9b1fc0cf
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/64bf0500-e6a6-489e-9c91-51d1a39f2e6f
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/e58c84a0-b9fb-4dd8-a213-26492f64d0c5
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/daee4a2e-c40e-4f96-a2b8-8847045a4b97
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/17fa5c33-bb04-43d9-bd4f-283aa42036aa
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/bd79d774-88b4-49c7-a0ff-e32b64a899ee
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/179009a9-0597-47bc-b93c-e815eb007c89
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/73d55014-09fc-4ede-a135-e8ac5dc28cd1
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5f37bea9-cf92-4f04-9e1e-f98ec41c7bbb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ffc6a42c-4cff-424c-aa6c-2d91a019655a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/a354a807-1ecd-41df-80b0-b673edd22881
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/39b0090a-0d15-4531-a695-0f517ab7badc
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/32f198fb-367f-4372-afb2-bcc53aec7d87
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/94b68e95-80ce-4609-bd8c-b16611b9030e
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f47645e3-f03d-4e94-aca9-c7b89ac1fa30
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/52a67221-056d-4594-87b0-a2c2daf28844
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f79ebeab-dff4-4780-8c09-b189e23419ba
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/0ece1809-6514-46fc-972a-78611c15ab26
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
