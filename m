Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442651;
	b=nDjrb35fbNvy2wRi1TttbSejx3FTCJUUQOcxlfVq1vOKE04p2q/kXM/idOHtAlBU7jj6
	 MKf2sglls4wByOtVNXFg6yRRJig/YMeInoJRAfoBZAWJWoL9aT1GbuDZ3ZYVz0vAj1UOz
	 ROodGNDe+WNTUV/Ga35mvxzhhIcc7sKgZSAeDyF4WHFqld3PTGk6v4M2KKEkMhfHW5qKf
	 q59yV4Uh4HHmHqdJTsap/OcA8f1jnoZ7I7Hd+LjPYEZ5qiQfFELvQk1vGiw2Dd8pZHF41
	 ePEMS23agg4EMuKciOJaUWo5NS3f2BpA1fb4GOCCGe5sMqfdPNJurDOTWwDfh0+33xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
	b=UbbwQFXO8AOYTNKCbSJrkvO3vpSDyfLPsPxW3EaHtYHWetG0u9UmReNHxesdZsmJ9QYu
	 TtbTlVBoGxTlTsBD+NeqId215rixpYWGdV3gP+A/GMdNbElSMD3Q4l2BmboFVAKoXarM9
	 8GWXK7PH72qolS0wbN/uOw2TAO4ludlF145YI5lweaoVw80Oiprlq0LVoEYD5iN8KpoSd
	 bRtb20iGi5RwANGl5LxPyISJIfQL/MbTq6n1M5itL3kB9rquvkcgadnddBexQ1LXydNBg
	 loW3L/393fA83vk28N8P+iKfJkq5hhOA/IE7TGjco2tiOodXq7ZHClFQ4Bkivz+XPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB34F606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB34F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2977946c88.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442650; x=1798047450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=cXpEIaaZaBFutldVCZw4m6Xu6aLvEDH0c4YmY9+Hxvdt3++Y/nwUYlQIVXrEiUTXb3
         fBrdauLlRdX1L/f8bvl4nf17hbISnP+NI3bje1MSXL32R0Utv+Y0sIi2cEHpJ0J+Y1fN
         e7oTRudO/m6vYijeBUNEwwyG09OL4BBz4B6e/b5HgLf2TZKWPAFpS9mmCLT1TVSG1AgC
         t3IfuF3mw7T768VPPtR5xQd/qsuwNjxPXhwnZMPC2Ly2zl1s3g0gqTHIH5o6WdouDOoO
         VFLdTfcSf2xq/tAwasTfC7AzC/WDiJdO9ojlmg1CiBo0ida7gKb54j1ZUzSvT3/FtBND
         htWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442650; x=1798047450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=NxgVIro9ibJiJC3hS5JfivjuzhYqAK3WOgRL/fsA+0iBG8511H163TqmcGblliWuPh
         Vy3NVKbW0mk3pAuCA9v/3KbFqmC9mCXAuTpNGwK5286zd+xUVvDLgzQ1Iy2p20zfAvjd
         rROUsyGDpnnsf4nFvcPArJjTq67bbrN3GB6aTWwUT1rBfQAD2D/wLAtDUyOVEYF/NR7P
         KIXP6qJQxzXFJtuQSS2FjZsLJDKrkZOoeA98hNc9OeOiLUDSIaAvJW3ZClFXaEl97N5A
         FdWkHndwFzfl7GsWlp/ZXDkwS9LCF+nkl6naib9AqpTj84UDQw8dwpC3F+AfB/9uCgJn
         eZcQ==
X-Gm-Message-State: AB4q+uEeppqUs2Xayw7bXqPbG+0KgEKRJoA25J+JFzRikhwnDDfUDnj5
	yYCL+LEg5A8ELZVBANL67ck1EqvLv/KLFmwHnQZbrTXuLuI4PG6ISnNN
X-Gm-Gg: AZFdTZeSA2d5B9TfNml23iHsnW5Ub2mVb4Mxf3pPetOCP2XMkwNneJd2J7dKR2NeJIR
	LLyXZG5EkIg/JN+/VTTIFmmp2Hg+3zXrT2EIJclsl4KTYkuzPBwzjqEPjuXHOplL/CDz+PrK50G
	+oVtqfIRD3wJ1yHdtiepswpxZ7/bqSoaAJ6o69JSyouX3D/1tTg9QLyIAzXTYbLE3ZUiBmm3d+i
	L7Ng2g4OhJOcdMbb8GBmFoYBvPdpO7WD3t2oR8iZlRLxvgqFUQDqrooDPRRbFrEVJcO/OSHliDA
	2CgNp3TH2Q6jwzM2JxejegM8rX7yhqDLXF8OnigrMj58I+egEfxanfQDNUcJwfhO5MNzbK5CP2w
	cndBH/oq16oEE+FR4lXVOoSGJusLHodYDg93XSY9EFyUizKB6BVtJUjaiBiqeNL/PXTZfyquNdh
	s33vPKjnzuk0ObpUODvlDmJX7eElF9vw89dcnZ3obJLdBa7B9qbSbFk0Dixk8lAGUrWdMcULb/n
	/nMDui8xHbCI011xC0L9eBELCGTtM3lhYxaLXueebP9sTegtKwuSCZmWaNoXRZ64q9038xcJG6n
	KElvA/4aqLtGQJnEKhAMgtz3qy7+rEPtIRM3O9L2N5EZ7cyfGlopOG8L08d9zb5CE+K27FOjogi
	0Zp+CTf9vqbuJQdW/oab+wRihQddePg==
X-Received: by 2002:a05:7022:b154:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b85922e485mr3141982c88.21.1797442650026;
        Wed, 16 Dec 2026 09:37:30 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:29 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:20 +0900
Subject: [PATCH 2/3] pinctrl: mediatek: mt7981: Fix names of wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-2-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1669;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gTCjk2lxPyhXuvSG8Ep+ckb42t8mSp0FuGuQsFO8YhI=;
 b=/mz39SZb/7xRpzvk9/sgu93rGdfcdCvOGh2SalyRr9/idWHrsBoc2aqbq1jfk1Wxu5MgKtTkl
 h9OSGtWd5qRBV5kna3CPS0/WGUSlO0VWOikTDbGqiEB3b8WmZVF8Gmc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The groups are registered as wm_aice1 and wm_aice2, but the wa_aice
function lists them as wm_aice1_1 and wm_aice1_2. The pinctrl core needs
the name in both places, so neither spelling works and these pins cannot
be switched to the function.

Use the registered names in the function.

No in-kernel devicetree uses these groups.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Compile tested only.

Fixes: 6c83b2d94fcc ("pinctrl: add mt7981 pinctrl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7981.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7981.c b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
index 62fec9094..4d82c7848 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7981.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
@@ -950,8 +950,8 @@ static const struct group_desc mt7981_groups[] = {
 /* Joint those groups owning the same capability in user point of view which
  * allows that people tend to use through the device tree.
  */
-static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1_1",
-	"wa_aice3", "wm_aice1_2", };
+static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1",
+	"wa_aice3", "wm_aice2", };
 static const char *mt7981_uart_groups[] = { "net_wo0_uart_txd_0", "net_wo0_uart_txd_1",
 	"net_wo0_uart_txd_2", "uart0", "uart1_0", "uart1_1", "uart1_2", "uart1_3", "uart2_0",
 	"uart2_0_tx_rx", "uart2_1", "wm_uart_0", "wm_aurt_1", "wm_aurt_2", };

-- 
2.53.0

