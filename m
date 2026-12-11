Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969877;
	b=2TwKoFtMZQz5PVCxLATi+b0ePoBc+j3ZSHZV9F2y2o8MKxwVjVGQURmiu+Lp5Ggj6M1G
	 iKiZ7iOAC6gVIPtD3XFDzGJVsb7CRKu/0UUHCI2KL8ki/4AdFWvVOUF3ZniJAoS6vphBd
	 4vXTOjOuLvjB52Pwi2GEqhc6Tk6hoZAJ0yLFczQ/XUPrU4y+CW56qUVf8XzU3CjObUx/4
	 h+L29ggP3EcWGYDgImHvPaK8iEqxPlpMJjz9crngwnmSu9M5EKc4p5KISqwayrdcgDSRM
	 KdiIMvzRmv9QLJJEhuwdHt2EC4dfRcm555a7WLnyn8dqrdCb5ZP1vUPdn1G3BSz3YQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kMWbQ102vGJmQZqkLEEBWlYEPGy0rNyv//OFFsTlv8o=;
	b=SKOINqwek7vcwEeBAbkWi+CToItyOdMUL+3WKpOM8agiBV4/TW9+0UdyNMXIYReBFddC
	 +6b9K9hKCTB2LHbYxzGvaruxeie1EaLdiRqc6vi0gvFJ9scKfav92C68LF4zB5smdrAe9
	 UdhGa9oP1MAfwzA9Vwrcy6vqqixK+JH8F2K2m8f2Ytp6u56G5XixZpobnT4nO/71LDrNB
	 h7/FvuIB/ozfrIMvrp/vvRjcVVM8r6MfTTXqvT9/Tiaon8ibsXKSMOgiInYgoXmEjk7qs
	 nhQJ1UhazVHmhbER8dmLr3jIQmIZl2ovavJ/dgJD1MUuo4S1uFVbtoT5SabI1TDZ5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yR4qORZd;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725F2606A68A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725F2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yR4qORZd
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so304866eec.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969871; x=1797574671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kMWbQ102vGJmQZqkLEEBWlYEPGy0rNyv//OFFsTlv8o=;
        b=yR4qORZd5YqtxZqESJNjMmoGVlvbr/ds1RCiydSrT1VBFzDvC4EL5N2cI/HwUaz+cl
         6Ba//ZwmQ9AH0dkPZv2Mcsc2iP0fi4BUzDy5zog8MCX1SNuXH/zuCEUXzgua5LF1pao2
         gV2YXXKl8KkvLkpLPQ3AXIE8pFMKd2N8BUSveWRzVTjKxk5Blz/qq/RG+pqYHHcPP59B
         z4pis9lsrVjxWLggdMivAy0gl+EzpQ3m2m7LigJciR0Jnf3n/7jQoQxAjJ0UcOayHjvJ
         n+DUSI23BIWCbeVHiyE7rwotIW05I//RlesXh6ZgDgoNlezeEBZkuuiI+SCuYtdvVHfT
         +Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969871; x=1797574671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMWbQ102vGJmQZqkLEEBWlYEPGy0rNyv//OFFsTlv8o=;
        b=pr8CSM/ZJjff0p36EoZ7f1cP9OztqTFqSCjZyJNFJ3J1fs2tLIgSXHUTO3/sBACwLK
         dRBcjuZ16mZaZt+8thL4dLzdShp/YJumCeOYb/aPlIF0v9U2zvfY5GwauDOSHda76wVc
         ZZQmeb96S6NqIRkwhBLGkq/M74FM5VVmcw29ACBuASe67P+9E43CnHSAgdFy89GeyGQr
         sQWN3l1lnIyjYrOxQJF7OEUJE1QmZL1gmeGHSYDV0pv/sn+ii7ZzN4iBP/YvmPuF9vuR
         BU2Tw2TnO17Al1RDn2KB9EXnka29VMpUyJU2N9JXtec1YVdz9YtKY9pfhhAh2G6pwhSZ
         HGgg==
X-Forwarded-Encrypted: i=1; AL+hErGqmDaY/Nv3kPV98KUKy59au5dYdFU+Q0wRcNw+g5T/MFgLYW0SijKBi5k/lqBRnwZWUUM/LzEXgexL@vger.kernel.org
X-Gm-Message-State: AB4q+uE9KVIw/UWEHUQk1eOOGX3ocZak4uKIixtAWxPFhJnqtsG2E0c4
	4tSRrrePOijxA9wFfa2ruZigVFAbJLcH78uthwsmgy0W7m1D+8MzuWFh
X-Gm-Gg: AZFdTZfJ1iIsEDda14BH0xXFEtSJPDz8pNK2cI6y+zVLWfkcivkhy8K8yBLvl9J3Sds
	vDH+NFn4IP6XSzt1uX96VXAqpUO0pBL/cfn1jTOsLDDqxTssC7PjvZl9VsqIwPg8Af6tLY1WtDl
	LF4c1+wg/WLa+J5Hh+W2DT41EBXd8ManiS0rQ6rgwTzUrMd3ZSp/8Z43/xxz1WqUYkHMBId1CV8
	+h+BrjyXne+3nxbZpOvlmHnh4Nm2hFjtBX+/y5NORuNA5IqZqB3UD5cZpwZZAPsHAxbyLBvXqXe
	AFcwcHy8ZeBC7Nsnn2+Em7c5WvbfhFfw/OwF7Z/QAdpgXabBTsloTzeCI8tcDTo7ihgUIqR40+h
	WuI6B8jZQDVvydYJgWd6/3B4pODRStUZdn85cof3oof5naUjATcsgYXBgkErESPpDKCpgAkWamL
	hLXJjCXf+E0PJzkIg8JablaKAs6EsSlcU7dk4Cl/9AMFdpMBKmiKYBA9hUpT+Ugjp0OODKQhVX/
	XhhYKA9csETxPrbv56fyWgMk+uCM+gbAZa9I+346JRx+oGSZZnjQl7TYh/FQ6urvA45pVKlfVyL
	SlD4EmwikDckF+kl8Z0p0NlCK3eJLT+QflTQaAort9co34WVnDkTJn+bSfV43JIJY9D3F0u3xX9
	MsgbQbby9PkGmmCMrhGn0nWuCjmguyTgAzFdlDT603iQbjVk9SJPgKZxHdDKLaL6LuyMkOepWv2
	YB5BCqA/tZikNZ8fMp12iL5gOZKwB87nrcPe99ygYZXi0fQLBtBxQ4lstzpBg=
X-Received: by 2002:a05:7300:ce90:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-389e7aa0456mr584163eec.14.1796969871335;
        Thu, 10 Dec 2026 22:17:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798af3sm2410207eec.21.2026.12.10.22.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:17:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] gpio: mvebu: PWM polarity and noirq resume fixes
Date: Thu, 10 Dec 2026 22:17:41 -0800
Message-ID: <20261211061743.887745-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two more fixes for gpio/for-current, on top of the v2 series already
applied there [1].

Patch 1 is unchanged from v1. .get_state() never reported the
polarity, so the PWM core showed an inverted PWM as normal.

Patch 2 restores polarity and direction before resume_device_irqs()
unmasks the lines. Since the wake-up support added in v7.3 set
IRQCHIP_MASK_ON_SUSPEND, the lines are unmasked before the legacy
.resume callback restores those registers, which can make a
level-triggered line fire repeatedly after a power loss.

Changes in v2:
- Patch 2: move only the line configuration (out, io_conf, blink,
  in_pol) and the PWM state to the noirq callbacks. The per-CPU mask
  registers stay in the normal phase. In v1 the noirq restore ran
  before resume_device_irqs(), while the irqchip cache still had every
  non-wakeup line masked. It cleared those lines in every CPU's mask
  register on MV78200 and Armada XP, and unmask_irq() then set them
  again only on the running CPU (review). Subject changed to match.

Compile-tested on arm (multi_v7) and arm64 with W=1. Suspend/resume
not tested on hardware.

v1: https://lore.kernel.org/linux-gpio/20261210014501.22418-1-rosenp@gmail.com/T/#t
[1] https://lore.kernel.org/linux-gpio/20261206092341.951083-1-rosenp@gmail.com/

Rosen Penev (2):
  gpio: mvebu: report the PWM polarity in .get_state()
  gpio: mvebu: restore line configuration in the noirq phase

 drivers/gpio/gpio-mvebu.c | 85 ++++++++++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 27 deletions(-)


base-commit: e78236a3cada1e34587aa9bc6e31130b91827ef5
-- 
2.56.1

