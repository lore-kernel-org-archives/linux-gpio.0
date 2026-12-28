Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476877;
	b=WkqzHX15SxIkaTHlxhFsoeBuSfNHaIwucSMweyFCUQQOfk30R3pP6+tBEupFgi/CNA4H
	 znPxfWxvMoNfRZJcrq161cmf5TsZlW3lTF5AdpkWZA/+/V/15ty7xQqQTl33N7HZh5XVE
	 dbTNpJGIMt2ts+V1vZTet6bv0OfrzbR06qaQa+DPk0kVJ5jQrsA6/HF1h8N+S2F3QT+Ju
	 hWQmB3OQ7kMk7pt+KtdQ+eAmaG+DxGX6vMzOG+uPuvJu6Dm8cSUB3HcjkkB8RKNFH8RTL
	 45VN/oNb5XByk0AIrRmEMt+duK32PjBxPwqoaFGdeQqj9zQ7GfgO1iUaD/IF8sn1ovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version:X-Mailer:Content-Type:
	 X-Developer-Signature:X-Developer-Key;
	bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
	b=qn3V1wFND5DkAwjDTGaAIqK3Uguf5egaWBJVHSv9J+uiVqlJMEQ4RPQPuxsFC4GYt8EM
	 xz88Ylx2eR+kWoSat+JXPK9VOQEg0XStnA9h1rl1jZPcPoM1eEig6XhHbzqkEam67HbJe
	 +4Yu/2txT7ZKvumh8mrrEqnfg4LrbhqlUhQjTskhpMtG5/vjMqJQrDyw5RAvmrBRm9N93
	 UrMmsmQCdJ5V0nUyTEqa0e84VtqaczVOgOq4KfyOi3DGdOCtuzeXDC9im2MC7x/Ru5pR7
	 hSVFj7ZK9urzOR0EGYbM2iPATyRNFAPgEo60EGNxzGBvLlU/Gz4AQaOFmiDlz55Mwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D54606A335
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 16:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D54606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so756466285a.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798476876; x=1799081676; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=WyjTobjWGWySgbanwxUD/KClI7YMBhmSMOSds2KLxJ4jzchiGldbPWdN3IX73ICtau
         lvc26BJb8WwAIGrDbz1HicTuZNgtmtWHOZqwP0c7bZsTD3dOndh99MlhvnUulZgJ5/9I
         AZlgXSDU02WCT6BwA5wqQMdl+4sb6YvZ0IM6DOIhIBStMG8aAKadaRkg7JmgNqr0S9Nl
         6CgtHYZAcH/Uv2LI1twulQgEJPxiCEg9VwNau3YToHqsE+fr31YFRKZjTqJ+sAuXPp7l
         tdOT1hlItwWqnVS65CCvVJE8VDUAHQPm58IF5rbeU7u5VeoG8VrjdkL6tNfx6NKHdquL
         FSWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476876; x=1799081676;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=BzB3dHdO3boReUumsSSrHdzK5XSTwPlXeaPA5I+T95VOftoVO42qXKnPh5O6Q9ySm8
         nhiKH2Ack3fltTIWAlJJxwYqTZ3dtIpvH21VywL4+n6NWgOrYGvugYqqNCTOltaNwevK
         ev/plg2bC1nyWrRsjI8CkaVz2Zu3bOtGib+j4KaRDKhTi6wA+UyF/Uxm98ViT7Towohe
         KZCM6lYbTPpcvtVd8DnQVEHmg8YcjF4yya1uKr2WM8fGZ7qyqEd0EXETXLA01OYiQM0u
         WPDTp3LgEacnID6acpSlqg/y7e5wXHkeU2NXkLWMASA8OIWtPA6qEXjO5Al6opoFVU00
         hIYw==
X-Forwarded-Encrypted: i=1; AL+hErGInldyuVu7pcPkF+xWhr08vGM2jInpqELov+yUEKAKBLhRBeotIm/cf3rGAfogWhqaX8beYhF1s0T4@vger.kernel.org
X-Gm-Message-State: AB4q+uEnvp8QjiDgjxDUDnVUI4nRnnwQuD4WXijlkaKSNQLm2WWRo0kY
	jw+E/fFWAXzaDaJ0r5queVEoQEDbTtqdUSt2vBE3R/ADQQ5MOTtkv9wx
X-Gm-Gg: AZFdTZdVmfzvsWC0ziTiOTD/kv9ApqOaeRMW1TQaYsOPb0gOasFSs8XEsaZOy87PPzd
	R9X/5JCaL+IhWWrn7wR2sHwIiCFqKgAi7IOn0L/5vio26AQz5ehJ+RX5/9BJroLE6TI1EJqS/fS
	vXbJQ8DEyery0uWoTs+ncMAdDkYurK3U/uSa4UuqjFSSV5J/wasPj+C7jYv+8mzZ+UFRu+LVV7u
	5KZc8zq4UTx5wRKWQyypHAZpFaEjkkpX5GRiB3kDjdxmxGdvvuZLpYCdxZZ4NkjiipC2IUV3bUS
	mq7oYBM7B0j/3H99DGLSsobyg/QgSOx4n+xYhy2fXXoqPFcJHJth8xRFWXRkBgfK3TGB36S7jk6
	k6dEQzmFTDLBnp9I6oV+t6ezbLA+hBFVZp97N/uCXRuAs5DB5v6cPpi5CJZ9kjnAmdTmnHEXnNr
	hNHO7DH16F9H9yolBCS1botFOxIF0C+RSOhPNaMfF9t+gzj7Y8nqVa18bckTCnXVthdhe+kKgTo
	40eV4Dr6EbOuAzPYV5+C9pocfcqiv/S9QfB60i/E6/iA/0a2dWZtO2UskbExqgUBJb4la5FVD+k
	cuZzP7PP3bdKbPHJbEpmgI7SC6GDJgeEsn/dhlJExeWXUHMONm0Fj/zB9KYmY2dHqdH/5TVQE2A
	oAHSUOEwP5Lsn7qoYeid7gawEcpkabysH87/tQZIv1r8e5Ju702IfGCt9kr3KXy2/FdMEi4b9l8
	YrpduuiDwZPVLKBl4CAlq5J2Q/kD6qjwC/gHv3vlDYZl9J6CeowBPzi0ZJgvPGbDYDxVFVFkItz
	ICnw8EuyrFk9dMZlcrPSg==
X-Received: by 2002:a05:620a:448f:b0:939:fde0:a71b with SMTP id af79cd13be357-956248ca469mr3417450885a.0.1798476875867;
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
Received: from [127.0.1.1] (nat.dr01.bb.hop.net.rochester.edu. [128.151.150.104])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2130065485a.19.2026.12.28.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
From: Xingjian Du <xingjian.du97@gmail.com>
To: Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@kernel.org>, 
 soc@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Date: Mon, 28 Dec 2026 11:54:34 -0500
Message-ID: <20261228-reply-pxa2xx-pcmcia-13df5336f141@gmail.com>
In-Reply-To: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
 <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476874; l=1187;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
 b=hwhm9PIWS+pYk7lsPyzAvbma65vzH+/aN6HJfRb1YiVfzAbtu/ykLbJYTjgJTn4RzVg6Xr/nl
 MOsixI4RRggBPghEHfXqxhU6LFlkI9Zk458/4+z3MSF/9Zoy9GAHcxD
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=

On Mon, Dec 28, 2026 at 06:05:50AM +0100, Dominik Brodowski wrote:
> Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
> instead?

Hi Dominik,

Unlike SA1100, PXA2xx PCMCIA wait states are timed by the memory bus
clock (CLK_MEMC, queried via clk_get_rate(skt->clk)), not the CPU core
frequency passed in freqs->new.

On PXA27x, the core frequency and CLK_MEMC are not 1:1: for example, the
312, 416, 520, and 624 MHz operating points all share a 208 MHz memory
bus, while 104, 156, and 208 MHz use 104 MHz. Passing freqs->new
directly into pxa2xx_mcxx_asst() would both miscalculate wait states and
overflow the 5-bit MCXX_ASST field (at 416 MHz with a 300 ns card, the
assert count wraps past 31 down to 10).

To avoid leaving a brief window of too-short strobes while scaling up
(between the clock change and CPUFREQ_POSTCHANGE), I plan in v2 to widen
the socket wait states to the safe hardware maximum (MCXX_MAX_TIMING)
during CPUFREQ_PRECHANGE when freqs->new > freqs->old, and then always
program the exact timings from clk_get_rate(skt->clk) during
CPUFREQ_POSTCHANGE. Does that approach look good to you?

Best regards,
Xingjian

