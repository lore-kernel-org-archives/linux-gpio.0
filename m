Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008287;
	b=jU4kuj3n8PkJp81Eb5Uqty2Y+r0/MYl1aiV8SBTuO4uIRlxW2aWAyk5/6J6dbuf8PjiZ
	 Is2BEsoy4kLQ5IL5wl12CUTaimzYr2hviNjQhXVwCLaYUJ/Es+sni3wCDyiDZVoBLSfHp
	 jONBu1bW3UM+91lbR0zKzmxgkBSRw84WzvMt0QWKbiMeBlR1E7H414H4/ASk9AloEW81+
	 /XFaMjqd9rxjSDgnu8CTApL4jpco5EM7dw+zDUVYGTy+HF3AGb8pzouwHh0f+U5BsTH3J
	 LDwD9oQN9HZq6Af2zLoTWrUrDVFFge2xik5vGaoDY/sRpmlQBG+8eTK+FxqVyFFq4JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
	b=URVrFydV/I8A5tqREj+drZRBcXAEWOPpCf/yfmy7A1heDl57T+WTlYKoBRObc1AO8eXm
	 wHQl+Oiqrdr3oSFh59sPj1isDxKxXdoN3ddse/qUdo4AlGDPiQ9CMlINdMYsZHyfAu1K+
	 IlJbyMJ4BS0rUkllAAD7wjm4lIDD9mamziEq+eIsyQidDmbxHqyL2/MV5DVDIUH4NbnbQ
	 vMeJXPM9mXWo8JMI4As5qFL6RuPttYlnNCXsukIvRDob3xXkeHkvGSzv4JtD/VgSGL2uq
	 I8jNTkddtWQmW/shMCamYy/JskzpAqUmvKqN0rB1G8tV5CSvUCuyTEwJnHjXk4dOpMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bAB/kC69";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4CF606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAB/kC69
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1475144a12.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008285; cv=none;
        d=google.com; s=arc-20260327;
        b=A03syULDhYa6eDstXAqFfiX+BxRFhzK1sjq14iT8I8qlAMOvcS7pAmhWNspHR6TYkG
         Yf6/AIv/IS08RoE4qA7aXUtUu2qscEL9hqWfjeVg/nBkWdiJFzabS+Bc9Qi1DqYYWRuO
         PFm4O4FNYrGb5YImFPN08+IH1W6qAr+VNZAyT1X6X8qfu+XdPQbnOWVt2ZFQ2BbkfhrM
         TJyAejyxlGA9c6dQ0dpFqLvmBwEAVjPwSvgYAZrSlKAcO4zksxako3UypX6z8WopAln6
         qGOTUfecko8MnjHHwIgSTaIKeTwCIUnZ0LkgqajIGSdOvz8NmrAKfhDTB23Ipvh/HFtu
         q4JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        fh=furgaye5+4G4cEkESKpWzor+R1sgr2TkCe+KPF8jb9I=;
        b=TOWAcGSl1zDmoRJtxSqFTJdlk9mR4jGw4j8/pzASHCpOR6KinpYks917kVUgi/ZT4J
         YfM9OwBIJT7tERgeLTZA5z51pjfX3cbEOLd9MfPPj8dnMbV+FPizwOvcoIuFu4i3B3r4
         12k3jaeRvLoECbhtG4wglRCqSry0TOj8MGwWuNHPAKcMDdIksu8YMSZo7/4kYQ7qEdCt
         QW80DgOT7libb/D+DBB0/nr3PdDPGDnO3+EOTkBlREQ4zpGJIzgSzBbOrtlcU+I14iZB
         wZssklr08Pao7xM3gSCKSGatn6l50XSXE9m/zg+joX7DSce2SnB5qy/DDXWJOaWBUDbt
         lisg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008285; x=1797613085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=bAB/kC69W7f0tIr/rBw2XZZObQBZjt8EUvt8HiQZmCiRxg8C5tcmViXtwCpxy4YSNS
         yNpD7Bw2Kvlbx1dsWfYnA9eN37WXu8rG4jkd2ZvfVXHZGJ/vnBGSyg3+oia0HijqFtAS
         d+LY61G/XHLMwlU4fjbPbMmCN7F+qWhwuBOwMFr24+39WbuafArKu933kmK2pSdRWBwR
         fFruaDwMB4MgAzMbSx1PcGhtpgc9Lr+u5kZDxL1B6nxdR54LwmGwO06HtJfCm/f74cLw
         XGJUpzG9ffe94zZdaNNVDBqdJXF3rKJaWWAoiNTUrqg62pknxbkgvbLosD0Zx2/Bl5l4
         Ezwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008285; x=1797613085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=qG2pHj8fdPjktI9xBgDPj3CxkuTJPcvu0Z1UViuh/UxiK1Zs1qxi+hlL5QGMpVt2i4
         hnMaaF9h2R9oyzL429TjN6npPlwqtUSnBTNIRM65iRfmtJHd6Snbenpcwp7qW1t6zSXX
         faHf1/1p0+xDtNMFDjTOSG7CP75kXAS3wtRm0IFo61K/EGfI56C1b63225G3tBtHlqOY
         PQeR4f+iwUZVu0CJdOnrPniz1RY8pa9icA6odEul5UkY4ZvYV98X2dFHM/ZpxFlUgqtG
         xF6bCDMu1H2TGQpVlkV/gEYdCYjJ4KNukds4imYb2xgK+mY0F128TvoadKMnEIVXm3mG
         hc4g==
X-Forwarded-Encrypted: i=1; AL+hErFzGPn5hNQQwW31G9FBV/+Fu6DlceBDQTQ93mqBlC+XALUmOcXNhYRd8OdFzXwe+5XKi2rP2ea+pnzT@vger.kernel.org
X-Gm-Message-State: AB4q+uEer9knxIiHwl+Ivnl4RDuifVzUMCk4lwN2piog6SfVFhHIsCjY
	MGyIoZY8MNgcncXo9s8nRJ/5gYjfBZndLZij6X0wZPV7bmIccVHWH3ZhR1ylNofZ9Z9gCMMZIJx
	o+GgJ7V7UgyTkDtrnocHt40joczgmsqVRpHrs
X-Gm-Gg: AZFdTZc4MbGidxKy0kbS9XbKy273UeyFNg2OuDay7trpv7NCNlNrP6LO4Rg8gaCFz/t
	7cYcxCGhxkbLuNKp9PEruYiT1bpAo8eEBT8naPdlMtc1IMU/O7+xBVv80D5PHKiZAtXVTuKJGJ+
	vONH5WgVn3SGYYGEY1b4qmUSTziWVZiYwLY1VADwz6BuoNHlhYadudfpi/bkGdnIKwMT39Zg7XN
	s571oXzTzxp8yFRjWkJNMkeRmA0YkOgt40Vr7nA2SMFnakKo7q44lJbQxR1QW6myqsA/kuPVq3u
	C+xtvtq3YXACLH1gDoeC47RcQ1UhW4EtUD4A3dbyetOIrOxQRwF2gOjyJ8k2JZm/wU3SVSIlcbN
	Qgnsb1UYoVsTgLweY4Bgmdn/kSP1bbWwnSsBpAtuJVMmVzXL4QdGxYWmogAZORQMXCsS5heUWaq
	+QgZt2/RHwEj7PZt4=
X-Received: by 2002:aa7:db5a:0:b0:6ba:6667:a330 with SMTP id
 4fb4d7f45d1cf-6c16c7bde14mr1597258a12.30.1797008284972; Fri, 11 Dec 2026
 08:58:04 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com> <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com> <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com> <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com> <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com> <axvt1Omu2s-thviH@ashevche-desk.local>
In-Reply-To: <axvt1Omu2s-thviH@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 13:57:27 -0300
X-Gm-Features: Aa3M54pJP7aQ8d3pfN4tJVfeXTpnuL0-dagkXkmBDVYDkuhOKPQYdBlpR_CK3-g
Message-ID: <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:34:28PM +0200, Andy Shevchenko wrote:
> While I'm still thinking on a better approach, can you test this one
> https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
> and tell if it anyhow helps in your case (it sounds familiar, but the
> case there is slightly different, I would like to sort out if these
> are for the same root cause)?

It doesn't help here, and it doesn't look like the same root cause.

I tested v1 on vanilla 7.3.8, without my local workaround. Times are in
seconds since boot:

  boot  patch  pinctrl probed  LPSS probed  IRQ 27 disabled
  1     no     2.921           1.023        2.518
  2     v1     2.789           1.059        2.741
  3     v1     0.947           1.095        2.779

In boot 2 the line was already disabled when the patched code ran, so
it doesn't say much. For boot 3 I put pinctrl_tigerlake in the
initramfs and blacklisted i2c_hid_acpi, so the patch masked the pad
interrupts before LPSS requested IRQ 27, and nothing reconfigured the
touchpad's pad afterwards. IRQ 27 was still disabled, after about
100,000 interrupts, while IRQ 14 (INTC1055) had none. Pad 82 still read
0x80100102 at the end.

In Timur's case the pad interrupt arrives through the GPIO controller,
where GPI_IE masks it. In mine, GPIROUTIOXAPIC is set and it goes
straight to the IO-APIC, so GPI_IE makes no difference.

I have the build set up, so I can test other patches. I can also send
the full dmesg of any of these boots.

--
Javier MV
