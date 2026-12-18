Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562500;
	b=JR8f7PRz11+APbrTjtIU/iDa2ELgso9i74/sCSusyl5taV12CKDCcrgsg1FEhj1sxksX
	 YEUjTO5LqWVQR4RldIGF9ri2pbony9K+PJjGg3a7ec5i/qWEaf93SXFvZMWtXQR9ZcBUr
	 FCeYqm9rnZqTLs7qI6TpOVEc75/SUJ4F085dMWrzeS0yVuJ6TUJheQjkIxZGRyio0Y0hF
	 gax1HjqcpEWGWiR5cZYiKxFjUDKrTByl136vz+fSIcCWNAt42byLAHxk9a1aHHTLuGGt4
	 JyGcLTQr29BWCyff30+WIkWrVsXVXvoLCJ51mZtBvF6UNYAMzlZ/qA8ozFj+6R14vDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562500;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=;
	b=swHM83av0r6bZk8gJKG2UAjJip5H4CUx1qorGuG/3qulQtO8ZWgWHUVrcR1JZfYffNiD
	 5yvLG5MyHIOB8nxoEpS2+1/cbkS0EX5w9W71r3e+xQ5joGQtOr5qgTK6jbgNcgZA3I7YE
	 Gu++ekPYvl21rGKqZObjZDwoJle6G382MdxKbqIpmBv6h9I0RYHKkL/bkqtuHLUOMjcdz
	 SvWsxxjUsZNQKysmKvV6R8OyorcHyzi2IPCQblnqEkFMjGTDPBk6coPOZxybj8I/b9W4G
	 CXBOnlmgFtmjfI989Kj67wAxyUDIJrwdAXEDLGpileYoQkzhYlygJ4DV+Y57N1PKQkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7Gwxg8L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAF4606A31D;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7Gwxg8L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562499;
	b=gpkkC+tSQvo/T8ZPC+k8tyzTsfFmrr6i0qA/JvgzmjB2t8/yUoXGGb5VENNmBHi03odR
	 iru+7/VEu4o85n1GoUVdGQn1GKk3rtejj4Z1+y5CAazFPtCYeey8L7Eh4gU1yWVfQNfkl
	 epFZIrJPHDjfQAVFzqyolD0MBKlwOCYJpJ2SsniJKdhfC0Sh3+o6+si/HDUbSjGEU75Au
	 3Qq5zaGXVxbaRn2OkAvYJg3XtdL/2+/MAjfD6sWjNUtdF2bm4jKNrlQNi0PAEqsURnIWo
	 n45sUaADj2lOSmjjPXKVf9+C+0P2EvjYPkNwVU7F+amYMBfC1z/MrzECf0IfR0eFmRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562499;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=;
	b=ul+WAfJRVGNAHt7wz/wPR+I/zHJQfQeekd2e8nauJqdV1Y6rK+1V/lxX3+N/PUTkROt5
	 7ZkSLwuFN8vYw0TNJZ/ekIJvKOczDKFYPy+XNCtSqqP0lu/BpO1no2dwmDo40tOrj7Zgl
	 cfp24UxcHzleRmJl5oHV/TL525lYw9xQZgXoD9DRDwZdWlT+N7OYhJf+zaKkVli8WivZr
	 FLsYxCsv6xSFS+3BeDwzX+0QhIXUyyEpE+WTxvSZJ2BrBGxrzoXDglSRIeLC99RgC/wYe
	 Oc56hDgdy+iyZNHzQkYt8LO/0I2BnYlATTwOaCsuOhMsKRgIQO1u1wyZg3U4LjBB2uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56C921F000D9;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562499;
	bh=V5yG3gtWhS2D7+ZCSB/sFoGQ6bIE4CEdhBDrRnUqyj4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e7Gwxg8LYJ4vCfBZPgHnsE2fBseZhQWgUoVQX3y7OLWeenDNt8EaxKKWIAeHYJ6Dr
	 bmDxx7ZLqEQMs9e9meojnkC+DojYAYNBrQQxU8N3gUZ2YSwFaTUa/XWFY5xjxMz05C
	 lDZcVQ+uT9HA7zLw5FXs6TNKSyjWWlLrLAhnftowVK7aWifjIerZNm9o3dprQP1V3j
	 1bKHVkG9eVMdkT9jxBymQCr+8dcDtt57uBgck8qQ8BFrEJOVOS7kcMXBg2XpmQZ/SD
	 O+BBjRJAsfrsYn7UyN41ZmLhTUR/ZZp2zTetw3plpGGGfEisVqZ03PFxpBJSgo3/ln
	 mwpw9IMUG6m2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D486242647;
	Fri, 18 Dec 2026 02:54:58 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] pinctrl: mediatek: mt7623: Fix and sort the pull
 tables
Date: Fri, 18 Dec 2026 11:54:58 +0900
Message-Id: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7RhaIj+uvIdhUdoRaoolnUI0h
 Ltb8AAuX/K+963AFCwxXLMVAi2WrX8lkKcM9KBePaE1iUHmshRS1DjGqpQFsg8Rp9k5jKpzxEg
 XqYwwua7zBtJ6CvSw76N8b3/Mc/ckHffcbgyWow+f43oRu/f/ZREosKlkUSSrNNrc+lFZd9Z+h
 Hbbti80Ne9R0AAAAA==
X-Change-ID: 20261218-mt7623-sort-pull-tables-e52ad1d0c809
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562498; l=1926;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=XrBarXgJ2f3jPvytG8omhXCUpfCkfyTdM8wDW9VzCfA=;
 b=jrU48SsRW+pKfwcvN2uzi+/CXkTWfKGUtHyG5QKxy8/iZZhRjWwQTQU2EACiYS5U6zxdkFiVL
 fJyF0fWBo98DBtIKZ5FtdTNWBrfYUggzWPvvCRgFTq8o/9zn2bd+6I9
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com

The PUPD, R1 and R0 tables of the MT7623 driver are not sorted by pin
number, so the binary search in mtk_hw_pin_field_lookup() cannot find
pins 105 to 121. Some entries also point to the wrong bits.

Patch 1 fixes the wrong entries and patch 2 sorts the tables. Patch 1
has to come first, because sorting makes the wrong entries of pins 108
to 110 reachable. Patch 3 fixes the same wrong entries in the MT2701
driver, which is the driver that mt7623.dtsi uses.

Pins 119 to 121 and 261 also do not follow the PUPD, R1, R0, SMT layout
in the MT7623 driver, but there the SMT table looks wrong, not the pull
tables. This series leaves them alone.

Only compile tested. Prepared with the help of Claude Code.

Changes in v2:
- Add patch 1, which fixes the wrong entries before the tables are
  sorted. The Sashiko review of v1 pointed out that v1 alone makes pin
  110 write to the wrong register:
  https://sashiko.dev/#/patchset/20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com?part=1
- Patch 2 is the v1 patch, rebased on patch 1. Its commit message only
  gains a note that it depends on patch 1.
- Add patch 3 for the MT2701 driver.
- Link to v1: https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      pinctrl: mediatek: mt7623: Fix pull settings of some MSDC pins
      pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
      pinctrl: mediatek: mt2701: Fix pull settings of some MSDC pins

 drivers/pinctrl/mediatek/pinctrl-mt2701.c | 10 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 86 +++++++++++++++----------------
 2 files changed, 48 insertions(+), 48 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-mt7623-sort-pull-tables-e52ad1d0c809

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


