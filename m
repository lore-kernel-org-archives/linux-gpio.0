Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124616;
	b=Cb2gHyD6RSWavVm+FEFJrFL/NoCgmh0hSdqw8SXAx8KHnkRS/dBXP5CdmnOQPDQMDN2x
	 /b/7AOsRitgU83HiqjvNaJfdy/nxX8ATNF5GyqVrAtEcBvmYg4lAQ9qC0SSO2+wXaJFlK
	 swvFygmw+YZUX2XOGY/tz9QXmImvjZ5kzUv1Gfj3f5Fw/jwLDTszqOKEGouSB2pPb/qjH
	 tooTqtfZQgs2AbCW8uWlahohyWg3MdOzTcr86crjifHyRIH/Hg2PgINRCuC2ajeSHvbiO
	 U30LgZJF+PlOt+a8QLZN6SXzpovPYzUR5IkaUXLcFOvEkMUaAfYRVn6vZe9nVQudi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
	b=eiw1df5ebrRALadulJ1Ee+PtUdLKLXZj2u5GzljakKNrNTIzovJPdy7WZWNVuZutqsWx
	 Mmx5Ei7ygezZIL9KEPRQcvJQJbQt4eGN5YHC3tIn3bjXPH4z5mKNmVALHYnn6RG2EZ/Fk
	 7XTW0J3tH2SiPh7MkuPqXheH5HpLu8WjAQFZUIcWj2BSjX0hDQKU9G2b6bimUtGpWMj2n
	 hgwI1HkBStY1aRBFyKUxagHYHZNAMoOBMJbTIF4wKkRVTclZCZTP9HU4kfmI4Fpekvae+
	 B+bkvY7Qfd2KjL6y3sGINut0H8Fpx0BYJPOcBCO8pgKl+qa4PGPa4aF82SR0JKahJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvireJqR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6015C606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6015C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvireJqR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so3147214eec.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124615; x=1798729415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=LvireJqRiXf8gmROjZrQ5rizx55pvshuK7tKa2EwQGyF2SGzbOBxWgHsAaOGNwjx35
         eCOOGN9fiZ6OuBamLMCKMHtvYH14lEbLT3P37+jUr8b2O3/9H4+L7SdsKrjYtHbsWBBE
         yndAYfK4TuCAuCOzl1xIkR3Fh2TuZIv1i/qJB7hRSmqCKbUEum+W2Hl7TZ3UqUWZ9n3x
         APbmkI6LMFQJ3poZiDhcvuavsgxgx7yW3n8SoBc1juHOMQQl9nIuCAdSr69tQ2RLO0/E
         vyMig8icoYBJ58fKKWC/yLg5VMG52QWPQjhY9yA/iTQV2ajve5L2XtvWrcxFYb5mbn9h
         bgeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124615; x=1798729415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=VLEjvtN6ytSSeDnMMUbQrKjHS2P7OpKZkvEHyjRkv+7MxkPMIM49Klj0fJbTHAZ7gk
         WM2Lc2AGcB2G83JpaVl4JdJ6Uqc6mmcD3OKxuC7gpBYFG9hL7JkA9d2U8reiFZQFCGf5
         PhWwgX8fRZjaKUt5lHLp8OXdvf1yLwhb2GaS7D5ixalbqJ6dp4AVRX0rgXpfsKCw66xb
         zOk5wrtyG4C1eWMvRjrWuAT/dlEkkNYMG5KIsh3gqpdbrgq61TdYJgigDoLFiAw8TDMe
         zFzM5vf/EE2BTWCTDCRba/kI2HANKmw5V+Ezimg8iNqurnt9VWO8XOIf3UCGZAy9zPXi
         IjqQ==
X-Forwarded-Encrypted: i=1; AL+hErGSPAcyaHXNQBtvnvAG41V+afVmaN09HSPcN5ZXJIrqV8rOieJtrKAl2FXF+orXkZq9+5+i2crTbBsg@vger.kernel.org
X-Gm-Message-State: AB4q+uEQnsnGcE0WBe+Np2hRwbSr1/glgOnF/USc+wA4fPiNGn2D3A88
	L6mEpG2+FL7TeigQnjhX30Nh6tD7Oht3pgQ7m0vnEIpfVV4nSpMC9VWw
X-Gm-Gg: AZFdTZcMPUmYhRMOqH4EotslsVYe04DcgYip5oS/sKCbZq1TtVtSyoq0qChLS0Q2/Mf
	7laCc2pwd/BkIueAJq7NrviFyrMWbBKrVHuCLHIvpGiV/klLo+J6aJ8tI3Iw2LfjtwNtsRlwOyz
	Vlssf9pjkOD3DBCEl1CSAG200tOyw5/n9Gr6NUT8s/cPrO8Bcomj0YRbMtkBd34dE6Q9LRNXhdF
	HKRA1YhNtra6RznyfkN3A5PGKYsiRZnPeEGR9OEO8YJUQK52gi1Y7g8QpSh5Wq0acnmGOP9Jpwo
	6YXdd4oNVcG+aoRgme5zATGj9ouTmK5PHlB2b7PjM5GpClPnBLOYCkdoHrAenMiA01cOj5Kmx7v
	usTvMbMcjl8XLhpX1Gap0c/78+/JD8hgvIOmGnbjKGQTMnri3adPdGaxH9fR8RTY0gPQPZlGqfX
	zKJBSDTbffhj2f8rBv6aJEaWepgj/k5xu8q8RGATpsC4/xEhUrohs2fbxd2ujgn/Db8ZNNQ0gaF
	ay9qQnXFNwR8zPSpVOZp3MWYq8w7se1bIec13ak1xQGWlvagUKLT+hdOaew5uoS81r/Ax4sCNMl
	Kz35xhAftHPLQUAfLn7/n1+sv+mOIXl5s1zChmXCQa0mF6tjqG/cVvJXLq2mrT0vStwpTPTecKT
	vImuXuWE4Hz1bZky4YamnpjC47rRol4aJc2/z3XXHKpOf3pWk4zOrA5xV55hOGExVnsmb+r/JGS
	w=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr12987116eec.20.1798124615460;
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm3430251eec.22.2026.12.24.07.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:03:34 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 12:03:29 -0300
Message-ID: <20261224150329.30461-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 21:13:56 +0800, Chen-Yu Tsai wrote:
> Write 0xaaaaaaaa (0b10 per bank) instead of 0x55555555 for
> BIAS_VOLTAGE_PIO_POW_AUTO. Hardware-tested on Radxa Cubie A7A (A733).

Thank you for this fix. It also cures the SPI-NOR on the 1.8 V bank PC
of my Radxa Cubie A7A (V1.10).

I compared two kernels that differ only by this patch, alternating them
over warm boots. Both are v7.4 + sunxi/for-next (c9700803) + Jerome's
A733 DMA/SPI v1 and other A733 series, with the same config and DTB.
Each boot reads the whole 8 MiB flash 6 times.

- spi-max-frequency lowered to 24 MHz, 10 boots each: without the patch
  the flash is never detected ("unrecognized JEDEC id bytes: ff f0 1f 80
  00 00"); with it, it is detected every time and all 60 reads are
  identical.
- 40 MHz, as in the SPI series, 2 boots each: without the patch 11 of 12
  reads are corrupted; with it all 12 are identical. This one is
  intermittent: I have also had clean boots at 40 MHz without the patch.

With the patch, the 3.3 V banks still work: SD card reads have no
errors, and Gigabit Ethernet runs at 938-939 Mbit/s in both directions.

Not tested: eMMC (none fitted), writes to the flash, and I did not read
the register back.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A, SPI-NOR
