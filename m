Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442646;
	b=wcF/NS0P4VYTzlbd8UY+Fp6zmV7tXkZSpF/uVXkZyq1wNnyYhMhUQ2uJWMr0UG9fjyhM
	 CnqSvht6jMQ4A46Fi1qcvFJ2Bh+CMvsJhwGQtEL4rKY991gS29+WliK8/ONuuoKa47XlL
	 Sg9KcN6k5OIRipGoPOi9WDilTwJaho+ORsSIXOM/OseoCHrgItzUu4BcpLnmN7SGMonBj
	 6fJwD3h/yTJlV8bsZU2aKsrQnbCXVY31C9LFYplMZS3lG9sIR62EI9XRYowXtpZ9NCFIW
	 2vsuj/Kpxuj9B1J/ogLUQzDtzHRx8+UYfYOl/e85nk2VI/ttW5lIcrMCAI+PmNPWTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
	b=QN6mVoDDML2pfGYvU6c3D5vfiraBZWZZ9HZTQDdCync4tjnS8265HqFpGpAA5QYzuvMS
	 /qn//tuhQbDw/Vi9GjILEosqbbm8sh4uVeR+ddyjiQdP+F7t0CN2DZEFsMIzrBOuV+Ida
	 XWUw8HqKml+ciWZVi0KOm9PwcXizYRnHpQUwqwQDgPaJJROgX69WE/4DYhkIATpDgAwwP
	 VGMYDJQ3T+h0n9CrGBE8IF3WRSwn/bxDEM8EDbQ5sefhV3g51iOLqQ5Z1cEXD8Jowzjkp
	 /a6V3eNLuDpyzK+lB4YgYO9jObcRPhjI8j4hMNMpGXJxwHiwYsNJC7VT4zgiG7x74GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AAF606A680
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AAF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so4281096eec.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442646; x=1798047446; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=HpIFVmQ8BTthpY2YFaCP6G0ExwNCjUs4iy9QtWsYs5LcF261z1gcOV+JT6PBuhmCUe
         mmYrKgNeM0SX1utQmfhWTKM3X4rJ4V5yU44/7j+TX2r/aVlqkFEg3JO78OxfPj26h5cN
         NGOIaY9MbX0JjEomh7nDQsv7JJ2spi3Mf1WmPwP5uk3ZQEHlVXrL7lvIyN6uTce3UnKA
         KQiV/CBTLm8r43h3yFAVSCvX5o+VIvbBkvO4Q0qnA1Z1YPc0udOV27317IXRRw3JkOxd
         O7RUKtiUBHxrB4W4zfo/ii5txew8gDOprz+2V+bSE+gXfEbyj+LVTtRMmlqo/8YEIdel
         +p3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442646; x=1798047446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=h1TsUiTvwL5deYSmH4R+NTVTsgXnbF1WjLNZa9PWYF7MB14fFovnHzZOv19lv6bvuH
         c7ZFx9T6lmlZEJA4n4ZDmRE0bC1UP8QdwhDrqyPHOqnag0jz+XW/9pya7qnyTAsid7E3
         QZkG1BPi9QBO/tf7IyrF3z8KhZZcydSrOvEtruVicqMoyqVdlE8BIQ93krYIt/OEK4NA
         MMmD2O7Bkhk3lWzpM0hO2IC8AkMnGh7gMJTSNBF/ZIGucMOEdr2xH58BtPUiRPGut8zL
         rtJyzT+PC8JpD2DZ15AfYCZ7QDCV75xGTz3/xgzEIKgP86D/b/eSbATNEj7Z59xTHDk1
         m7Lg==
X-Gm-Message-State: AB4q+uFqXMRg9jws1/B8x6hWYb9m8Siv+QhM993+38mVCQ+fPBYI7vdr
	ukpokx0fr/6lABQiEASrIPZQ/TF2Oxx4URMv2RXTyHzz+rCmGvGCjbFo
X-Gm-Gg: AZFdTZfmjJ686ILS7bm+Hpp+vThYJNeySdh0lkEQmvWdIB0QVBs0mPT0hpP5mkeCkhl
	r34dNRcj90K2C1bTfKfD/rgJ8scMEndycbSDymOF/5oKcW8M897+yp0pRKEw6Zu4FxNYPPgNps0
	0BR/T2HGy9SK0gWaqT5De6F6hbvEuUvG392pnae6QWZjQJoWwBwpqCDp82Db7vHYKpfMPyKaGKc
	33gOLKU+WZRd5FF85zhSpN1Key3vy6Og13Mu9utTejMttz0EJyZB5rkb8XqtoaADppzdZopEapm
	oS2PkhpnW5nrIDbSPV6rgDr3cZAPF8oGygCMEC9trbbJ7JGdB6rymcVdcCmm2BedmuK2nc53Tpf
	If7GHToD1P9t4G77wLsCZRZpKKsNNvbhDsiDo099hccKbbHRRkObM1D4j1mXT6I2zaJXRcGc3SH
	WFK+SSgc0rE5EnFqyyihgw6SQdYFHSL5MC6PPc1r2owGwO0GXWFaFsQqPKhihUEwoBkmSKFT/Lg
	yqv2R6YGAO2tr1uE3lva1QIWtqMVyPLS8KUq+KuJiCSOy+wIGSuMeYBuSm8xVS9QuNPQAzSrZuL
	F1xINRVDQWVQHsz4lnVTr0594F5dcM/gxFpz0ghAvkDbDeDRcKDKYHsbudM0PFCqlVNwhJe+8uK
	jrx7M3M1FiodwcfI5QQ5yhHqfty6fYA==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr5061692eec.14.1797442645539;
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:19 +0900
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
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
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1671;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=l9m2SZ51l3NHQsS/adFjGyo2tS6FZ+paO6Ecl24boiM=;
 b=dw8+EcgsJ70PstIYDkV0NWYIOPSjzbXbD4l5UhhPDi+x7CFAvvZksvQbV9RiM0owufaNX4MSa
 2/amEuD5HX+BMvqwzd4hB4EUqZtrljZX5faZo0a2nbRHp4Jp379J785
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table in the description lists the groups wm_aice1 and wm_aice2, and
the driver registers them under these names. The schema however only
allows wm_aice1_1 and wm_aice1_2, which do not exist.

Use the names from the table. The old names never worked, because the
driver cannot find a group with such a name, and no devicetree in the
kernel uses them.

The driver's function list also contains the same wrong names. That is
fixed by a separate patch in this series, so these groups cannot be
used until both changes are applied.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index 74d52a741..eddbd73f1 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -176,7 +176,7 @@ patternProperties:
             then:
               properties:
                 groups:
-                  enum: [wa_aice1, wa_aice2, wm_aice1_1, wa_aice3, wm_aice1_2]
+                  enum: [wa_aice1, wa_aice2, wm_aice1, wa_aice3, wm_aice2]
           - if:
               properties:
                 function:

-- 
2.53.0

