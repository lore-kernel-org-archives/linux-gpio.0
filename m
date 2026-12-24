Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125856;
	b=jlsj6Ig8NT2VtuGRR0P0XZyM+00a8gfp829cgPRlLCGl0k6AqomuRXwWgt79tfrrZ4YA
	 jAaVYkNSijMbnYQpy9EUv2cEay23Zgui/k3f6BdO0NbRQ1Xb98aziYk2NtRWc1rin2Lk8
	 bPSwxM7PB2SfgDtw01Uy+DxXYXBvTz+guBSLIuRuSvtyqODop9nHufm5W7rDXHEgYADa1
	 oti4xDMrzCNFuF2jOukTR+T3p8pheKkxKBkKXnHEYJnZB4W2KdXnD2Eud6AYxa7IqermS
	 +eg1CUdS0hJ0ktaaekzu8Ptx3+WK8jW9IT5bfsWP1GxIAavOssYklY1voW5HyM7NEnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/AiYk7YD+Wz6xcQPm9NLHstI8VEbPkPIG5GPk975+F4=;
	b=E3y7ACAT8c0OFIRVO3DiLV2Pl1tThRKplZdx1Wu5HuoJoyP9wIhzqJmw/qb+nkUn2Bzr
	 yir7dcr05tIm+AXZI1EnRJjfp+NX6Ve8vAM+tTYS+86hv3heVcOSeM58if4Fxs88OxnpL
	 VW8oE+gmnEmH+FBlVrD8aPGTvqxnXdGcPXUV0/uIEiP23dig7vLjKWe3RvockGoqS7kY/
	 y1NXIqKMqQSJJSN4mY48pjyKACXkKfkpFXXXQNDUFlv/bVxT+0Gew06Kgwb4cmoNMGjGY
	 hgntCR8MWaEodP9/WQ5CYwUDXUCyaNKTKR4CvcnjDmMT4UwmEALOVsDPc6DBDWMe5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+UzCm3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3068A606A682;
	Thu, 24 Dec 2026 15:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+UzCm3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8956C1F000DA;
	Thu, 24 Dec 2026 15:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125855;
	bh=/AiYk7YD+Wz6xcQPm9NLHstI8VEbPkPIG5GPk975+F4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+UzCm3BdYqWmoIs+JqiDIAQNnG5huhjP1nDTfqBBaRaJL+jDX1fOds2lY9Td0jg/
	 ZmTfoDdsNVQIC5UKapzSS21jGP7PrlzSQxBhAFMEbMHAtKa5see+7DE88QtaHczX9L
	 XeuDx45nBNdSkGwUaj5qIXLeMwkPAnf5QpAx861XSn5xg1xyERrzuOZ29jiN6iWKlr
	 T4lQ4ENfoaEHg4kqYAseuJz18M4NKkeFh4TUx+HFwtP3mPsn+JJbGogIEqu5lneznT
	 TsQ1VUYtsicYVbGh6Vueq7eiUunroOHZuiznHbBFonGg4xktmZdoLW+Tii7CaDIKGZ
	 shftSMFTb8Atg==
Message-ID: <sashiko-outbox-287466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] arm64: dts: exynos: add initial support for Samsung
 Galaxy S24 (e1s)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nitescu Ion Laurentiu" <me@nyl.ro>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <423c6a9aa4b17cb3301592fd7c969994cf03722f.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
 <423c6a9aa4b17cb3301592fd7c969994cf03722f.1798121855.git.me@nyl.ro>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:24:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: exynos: 64K-page framebuffer mapping spills into
  tz_reserved_fab
--

commit 805d49dd1550c6642f1fc6bc5077c0b4457ca6e9
Author: Nitescu Ion Laurentiu <me@nyl.ro>

arm64: dts: exynos: add initial support for Samsung Galaxy S24 (e1s)

This patch adds a minimal board device tree for the Samsung Galaxy S24
(SM-S921B, e1s) including memory layout, firmware reserved-memory regions,
ramoops, simple-framebuffer, and gpio-keys.

> diff --git a/arch/arm64/boot/dts/exynos/exynos2400-e1s.dts b/arch/arm64/b=
oot/dts/exynos/exynos2400-e1s.dts
> new file mode 100644
> index 0000000000000..43b1237411672
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/exynos2400-e1s.dts
> @@ -0,0 +1,198 @@
[ ... ]
> +		cont_splash_mem: framebuffer@fa200000 {
> +			reg =3D <0x0 0xfa200000 (1080 * 2340 * 4)>;
> +			no-map;
> +		};
> +
> +		tz_reserved_fab: memory@faba4000 {
> +			reg =3D <0x0 0xfaba4000 0x145c000>;
> +			no-map;
> +		};

[Severity: Medium]
Can mapping cont_splash_mem on CONFIG_ARM64_64K_PAGES kernels spill into
tz_reserved_fab?

cont_splash_mem has size 0x9a3f80 (1080 * 2340 * 4) and ends at 0xfaba3f80,
right before tz_reserved_fab at 0xfaba4000.  Since 0xfaba4000 is not 64 KiB
aligned, ioremap_wc() in simpledrm_device_create() or simplefb_probe() roun=
ds
the mapping up to 0x9b0000, covering 0xfa200000..0xfabb0000.

That maps the first 48 KiB of the no-map region tz_reserved_fab
(0xfaba4000..0xfabb0000) into kernel space.  Under CONFIG_FB_SIMPLE,
fb_io_mmap() also maps those 48 KiB read/write into userspace on /dev/fb0,
risking leakage, corruption, or a fault if firewalling protects the region.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798121855.gi=
t.me@nyl.ro?part=3D6
