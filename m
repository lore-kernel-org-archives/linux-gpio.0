Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312163;
	b=TBDjx1b03gbsr8R+SLbmelDpPjax/JEoLL73YbPl49HjeRkThRDgAKecAdMHVS3cRSSy
	 XFF4/Kh8WWYAuI4V8N9MbV4UPqo/NNNQkDZc9XhQjRzUy0soUUaxb8YaI0i/LNr6qdry9
	 WRDcMc/jBR3xaoj1rplVn5PZm6DtO9zZ79oa4tQiLhJxgPSF707jx2RWDQYbTWlFQcZTi
	 MA+VY+/Wi5hX0wBHf69e5fRDpaCnWMMV4WQ/7F+QeiGglsgWHgVQLF5WWrfmK8SCFifz+
	 vDfKG7pF9wkrWFC6cZG5wD5O13GwLfCNFmJ00y6y2Xy2stgLqyaXWLflE9NNS5ZVCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
	b=yeQAG9rOz9oclqX2X9GEF0eE0zpVqXnCnYHSjZNrgWrN4iaIm0FQFE46ZOaNdlVHrGNM
	 FRxBcdbY74f0ms6OCRgISyeaj3dS8e/cga7SdMwbewTlqJPaP6on040ngoxJE8vQbpKSq
	 b97w0sDLGsWuDUcNvXpibSErFm4JSGz823sYob8ph41UvAkvV/OHblir05E60ZR1cc7MD
	 PXONrGp3hQ/3oWVWr4iRlyWyYcCWK4XUXefhdnSIB22O0qTDA7So3+RdHOAMrliAEQtcz
	 atIricUN4X9ng8Ui1vSehNCr23MxPB/IN2tWebWYW2r+pUxpM0AVyRzge82/FjiNTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCufZRIC;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A3B606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCufZRIC
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866668b9765so1978889a34.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312162; x=1798916962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=NCufZRICpgpf5yixrIAb1CRTIliqgdK9m3qx8nt0PZ8+8CqfNMrXuL6KLMPaaz8Bsj
         bb0asFqzmzhJsd2FK/s0JLSA3HKNBB7m80+Qts6gZA8fEfJkg8fSp8qx1Vs+qZUO8fFw
         3Qrdo4iUL5imodKEn+3Q1EmiwCYW15yqnWHKaBnIjZ/NLUa8Io8/CCG84piv45KqCVqR
         VKkOQiiDirLO5F+3TsZBu5YpX+bCJYZktkEOBKobfMVtxF8uzfGIU1+ASF4aACvzOT8l
         au41RATKc0+jFaQmRS13LIlEAipObvmVbpQvPLHkKLH2uY1qL8wuiHuNjrpJK3SNhVoH
         A+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312162; x=1798916962;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=nx+zEEvtXvYLieUBxsGfTAZ72vVDKJgu3ig2rdRFMXQFTsA69DhRHtTesBbLu8mR7l
         Qckc9SN1O+Y2nIwVGu46t5a7DBuvAvLTe51wg3tb3klXHGaRSS/WKNbijOSyduGwJgYq
         xswav3BTNURAiUUFWR3zW790l9nckLzFLh9g4iNCWqqqXxHZg5xYmMP3BPngBDg0zNmO
         H9qo6sUV1H0HZayKpefoWRwZHhI0EBpyJlIDaRFSIZSECSHW0fLTVnrpxdV2zgwr5ke8
         Q6cop3s6eZpl2DrT1fk2pStNrrkU78BH3hrpmh96Y0aj2iCZBrpmaYrdVcVAXp6LuMVT
         4ZeA==
X-Forwarded-Encrypted: i=1; AL+hErGvvqGlu60pdkGxD6GalxxDFDQxC0GvtZoWPX3aEYLtQ81X7Ngs/DRxgxn86XWALT2yR830J+9MvGXt@vger.kernel.org
X-Gm-Message-State: AB4q+uFodrXEeNUXmyk5+ddUffqAFOt9+w/yzGM09nbkM788CjoYXZiP
	aEEcXywwLAJVQf3EB9eIsE0sVgUN4VCxLLTGdDtOHrD7ni8TxLGCSPny
X-Gm-Gg: AZFdTZfyvP3eZSmkmyolT62veiQA9Ua9T8WxVGklIBuBWME4pdrYyxClGQuaVdmBNYd
	CWOEfrupxMrMdvEFtD2ULFnLRG8DnM1EaTDWbtSFUbqMIgg6X3iRDMw/BjaIVArrBSUPU5OZMaV
	zq4AmZl0cms7723uyaccsGiYb/Ej+aw32i62HuzHNW9t+qURoRhsanqazuoVxi+nh+bBGmwm1Qj
	qbdqvVQWeqmO7rtnMDjHghmcFNNIBqFrrbFBqiO7ZOWW6JKrRH894/0kXsihoMY9Vr9Nd+NndQT
	0horXmJA2NBtxoi/VBc7ShvMKVJCcrXdBdWz+Yel/MR2WqdiPfVHhydDiwOvRU1zFSy08OtrWNH
	Pd35czgacjbsf/3y94QkcX3E7TuxhY4tKd0A3nR0Wj14J0AlzVheA8RODa6DxkP0qcdAx9LjriG
	UmlkJyw7VZ2zh2Fs6Q7wL6Pbv+PuVE0JLw4kVwY65yZJ6ASK3DiNETaQPvFjrdTy7aMTlcIisDU
	vrM3N/rrZWSIxsZ9JqeJozDTTy4s56bwCcnNFxwfpFBHlMsOAm6/3XxE0eL00uLVf1Qq2JK8aPs
	Vv+GzCXvzQfXmEevZjT0Bilt/I2V8/CxqhDDPAeSquwkIiwR33wixoal3Yp3acER9gNDreCKT9L
	DbqTvgQq/g/FEborQ0RsQPQYSpd8cBQkVcLRMAk1kcCgv
X-Received: by 2002:a05:6830:2b07:b0:81e:abb6:749f with SMTP id 46e09a7af769-86683ff5fafmr12795393a34.8.1798312161814;
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm23587399a34.17.2026.12.26.11.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	Daniel Golle <daniel@makrotopia.org>,
	=?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Sat, 26 Dec 2026 14:09:18 -0500
Message-ID: <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Chen-Yu,

On Sat, Dec 26, 2026 at 12:34:30AM +0900, Chen-Yu Tsai wrote:
> > Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> > bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> > your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

My Cubie A7S is Rev B. I read these today on the vendor 5.15 kernel:

  VER_REG            0x03000024  0x19038101
  GPIO_POW_MOD_SEL   0x02000040  0x01155550
  GPIO_POW_VAL       0x02000048  0x020bac80
  SGPIO_POW_MOD_SEL  0x07025340  0x000aaaaa
  SGPIO_POW_VAL      0x07025348  0x0000000a

  PC, PE, PK              00  1.8 V
  PD, PG, PH, PJ, VCC-IO  10  3.3 V
  PF                      11  1.8 V, SD card
  PI                      11  no supply in the A7S DT
  PL, PM                  10  3.3 V

I didn't check the card's mode today. In November it read at about
50 MB/s on this kernel, which is too fast for 3.3 V signalling.

I also have two other GPIO_POW_VAL readings from this board in November,
with the same SGPIO_POW_VAL:

  0x020fa8c0  vendor U-Boot prompt, same in 11 boots
              PF 10, PD and PJ 11
  0x020ba880  v7.4-rc1 based kernel, 0b01 in both MOD_SEL registers,
              card at 3.3 V
              PF, PD and PJ 10

PD and PJ are on SWOUT1, which was on in the v7.4-rc1 boot. I didn't
check it at the U-Boot prompt, but Vinicius saw the same two banks go to
11 when SWOUT1 was disabled.

> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

The manual's tables for these two registers were updated in 0.93, after
your 0.92. In V1.00, sections 18.14.6.2 and 18.14.7.21 give 10 as 3.3 V
and 11 as 1.8 V for every bank except PC/PE/PK, with 00 and 01 invalid.
That matches the Rev B readings in this thread: outside PC/PE/PK, the
upper bit is set at either voltage, as PF shows here. It is clear in all
the Rev A readings posted so far.

I can boot the new version on this A7S with the SD card on PF. It has no
eMMC, so that won't cover PC.

Thanks,
Enzo
