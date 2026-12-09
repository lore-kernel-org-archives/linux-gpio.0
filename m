Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826949;
	b=HGE0IYHdOCWTjI19a9WZGuHnoxfOw/0ksJOJEA9Uy6um+vnO9Q5A7Pkj26C8WaMYcC4K
	 Kt3O+KqCt13eECPb01X1WgL5fhH/zTHG2UO6eCxv8NWQE18JePT+TPj7RWcTDXZ7sA+H7
	 Aq//pnb4EwFOXZxBK989/0Cgph/EvZxW93wt2oDaD9wnMedI7BsRJq9tceDpOxg28/tAr
	 F4NZLq1yDT7Mf4kvRiqhbb243f8/0uOg/JHpJS6YynxH2BbTOyrybcQ9rtx8LYKwpzKXC
	 jTbFyHJfma582cy5HDoUCdXhQ1alxlxBJ08NTxd9JMTWxWHLmrL/PhfxclS3r85kDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
	b=ELqNaPpkfOAFZsGLuCBCCxGdMoJBgfBTT9vxaQiDHEzMsrhjdcJ8Rijt/CezaTeYBrZh
	 lCfMSyASMFkoqejVkAKrs2wFN8xBFPZjG/s7QxNlQ+S9o/5npxAVdKqQ6L+QoaiLLcAp4
	 hv45REpXWwyafTlSlxRa0afNrH9o3ZiagDNAFPT9kZ0JBENsU0HwpCgPdjlWUrH9MQcov
	 +7MMPB7P0DUO2FxXyrRDgDHCPb+aQC/oT1KUQcnfiJgpjXgPH5F1YavENeBfXqDhjAtNR
	 O53a78oo1SPLafQepgYj9tndR2eJAXAfyjdZS+xvksOT/c/a80Vx2nAcbMIYFGCSN/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PenKgNbP;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FD2606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66FD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PenKgNbP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1452392a12.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826948; x=1797431748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
        b=PenKgNbPYoGyUZ8dGT53ubzSko+v2RWYWweVQvjLxDC0Sn53arX+g7XT9e1KMMJJa9
         rjOt8d7O15Y1NriLpl0psWWUxN2TJZ/K2bGiKdEM4l1oSm1cnIX9Hu7WbS1O3Msn2NiL
         /8Bewb8fbbdh7AQ211e7N3pSxhQ6lNTPclI+aPy2HzwxMj/0iUXyHRkJ6P9O1XPSSAC+
         6Nrzv8iyVIl28q3BbSZCDvqb047wLggPxlZqIdqKYYfNtYoeujEGVy5t6pu4TSlkdxNg
         003fAJRvxokOGA9e1R9+UJoD2JjezigkxQ5VsuVkLZKR1Sl1h+GTSWzRxT1SE3O4JDhI
         EiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826948; x=1797431748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYiEKSdeIqlFIwg9Fym9RQ7hiFmUIJyUWRejRv03rDU=;
        b=1Noo2o1SgZc2Y5Niza9wLHyC470ReT7sfQU8Ug95Y5wxUa8DEI1dK9ktCuj21Gdqow
         VNwflKMa5gSz5jw3VYtfgdRH/mPYdtWBx740wXVoHggSMqAHo7H0WXStwUEUW+0eq939
         a43RG7jsJuF2+A1fVJnqHBahskXWO1BgcVvF4Gt1Fh+gw/67jj/2RnSD5NsoQZMO6vt7
         UXPWArhZ3oqxBQb/ue4G0iroEruNXmbG9Wp/1PETW5UKgY5egHFIp06mlx5ovhSebnLv
         bG25KMTcGEnrC/YuRoV5tJwBcfzQyaGj0HlJ9uH3XlVclj9n3IHtBT1kg4iDxrNgKvUo
         jeFQ==
X-Gm-Message-State: AB4q+uGCkj2cjMlwE8HSwka9KWV6m1K1C1CLJ5s4QsT7wjlzvGO+J6GW
	U7EMQh0OTdrJcM8EUrTH3z8YUAHh67gzxBpz8dE+jW8fZlrLAZ2YyjXLgsFSC33TDBg=
X-Gm-Gg: AZFdTZeCs5ZZ+rWnVTZBwIofzHBZT283g58RHr19So4gk42US/abdKxziPCFQxGWO7b
	ooL9TslW9BmkN2rQFDvJq8ziicVbFDXZewCmjb1FIrS/1fLxrGX5ZoCO7p8mj1kt0Zc2CeLrLCI
	3vp7dfmReutfOW6N1ysvEqT6ic1ptoRsz0c2Q/XAI9C6xT6OQU1QzRCKPUgc8sj8rEf5OieRkrR
	EQKmOWlYm9Wpr3iVNGtf47OtrPgaCZcKFmlDjgVSDS5qaWCJS1iNQa6PyWsu7MZqeNMZ363c1i2
	MjmWsbrWPQ+dANcpZfrahZhptgzDZhz9GBA/WccuBRbROAdheDjPBoQWCDOWEMZtW3sgZjVAIRi
	8XBsboaGdNQK2Mu0A20/WNT4QVC6qnQKQiJhUeIBIdX0t9xtQTRxYVH9bfjrFYSun9YxFIyy746
	xAx4yqBVi/XOr/GHv42r/ZJWl3rS2Vh9MMXvYYI+zNTvT3HPJKd8SrtJ7WG51OAkRVBPNDnOQeh
	DyMqvflVk3UtWyoBbpVbhBuhrnmWVxwneMU8TowyhnLKwqzFBQHI3iaEa4+4fzHXRu6orzVoB8Y
	I6bg0NbzmJMMiydMOOqU0hmzKE6dizh5PEDmGI1/GfN3dCInX/gOw2WIR4Yvj4K7
X-Received: by 2002:a17:906:4fc7:b0:c51:f967:649c with SMTP id a640c23a62f3a-c559644baddmr236669466b.8.1796826947733;
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
Received: from lin-mg.qblox.lan ([185.177.137.147])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10698sm84937866b.50.2026.12.09.06.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
From: Maria Garcia <mariagarcia7293@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guy Morand <guy.morand@bytesatwork.ch>,
	=?UTF-8?q?Theo=20L=C3=A9brun?= <theo.lebrun@bootlin.com>,
	Maria Garcia <mariagarcia7293@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] gpio: pca953x: Fix TCA6418 multi-bank I/O, caching, and IRQs
Date: Wed,  9 Dec 2026 15:33:19 +0100
Message-ID: <20261209143321.95348-1-mariagarcia7293@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261123113234.197852-1-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series fixes multi-bank register access, input register caching, and
interrupt handling on the TI TCA6418 GPIO expander.

Tested on TI TCA6418E hardware across all three banks (single-pin and
multi-pin reads/writes, Bank 0 bit reversal, live input register reads
without stale regmap caching, and interrupt register latching/W1C), and
independently verified by Guy Morand on his hardware.

Changes since v1:
- Patch 1: Select BITREVERSE in Kconfig for bitrev8() on architectures
  without hardware bit-reverse support.
- Patch 2: Complement reg_direction for TCA6418 in
  pca953x_irq_bus_sync_unlock() so for_each_andnot_bit() switches output
  pins (1) to input (0) rather than skipping them.
- Send directly to Linus Walleij's current kernel.org address.

Maria Garcia (2):
  gpio: pca953x: Fix TCA6418 bulk transfers and input caching
  gpio: pca953x: Fix TCA6418 interrupt handling

 drivers/gpio/Kconfig        |   1 +
 drivers/gpio/gpio-pca953x.c | 124 ++++++++++++++++++++++++++++++------
 2 files changed, 106 insertions(+), 19 deletions(-)

-- 
2.52.0

