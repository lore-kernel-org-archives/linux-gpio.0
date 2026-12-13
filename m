Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.240.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154393;
	b=pL2mTFPryi+cgTsyZFLCQoMI7b+mGeWeYb7s/7Zdm53b7HiektbuesH99FwYTnxf8p1A
	 OlmLLc+4x5W8gwbpAhrwQrOv1jAyGn9Xqqpt9hexK7EHKT6oI5VOJ7s1+5OtzxXpLSrak
	 0fs490bzBUseVuNw1NEZxzqTwKVk9DjpeaWzyV/jkHk6e+PkSH/2Oy6WSCK4gd6pnClsX
	 C9RZjVhBTTvG2RmTHLZ3S6ZeXT+Jt/OWMezMvSWNpqPErXvdT78TxXsqhnmu172jGWiB1
	 MmI/zjXU15xNfDyZJ//umCmfFkWcUVxOVTUqngLLirovru+MHVka0ifyPhG0Erflsrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154393;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cm9AL7NuKECKMauqaj/Q1fP0KIz6xhA/0fKN5KgqNxg=;
	b=r0STuZkvtbmlml//305QMH854yRlHmgSKNCyYPXk9jmSAUPoQkPLDNNBu26ftvirRKL1
	 YnCzHyJ0D7S3cwHAD1AFJJxA9UbUWdhcRB3nMtRXfKnB2YdahPR8s964KTdFHtthtiV9P
	 +JRpyHyT7nh5P3HmPhoAdEj+B/W5PZSIveJ65rtJPWXLI3AOVyZ/3DhyzEAIXshBQmWd4
	 qSyrZVgvoaA3Wj0H9kqdKp/fLfnWOomP00H1boZtRTJLdod3S1FYRNSGth8oFvnuw4Lm5
	 IwVfFTga89ZIpW4wWd4evhaJkST8pSmWkeBTOPpQeVQ1lFhsdsJpVLucCPQLohtF75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="QGXDq/4b";
	arc=none smtp.remote-ip=106.10.240.145
Received: from sonic314-21.consmr.mail.sg3.yahoo.com (sonic314-21.consmr.mail.sg3.yahoo.com [106.10.240.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDE7606A687
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 09:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDE7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QGXDq/4b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154390; bh=cm9AL7NuKECKMauqaj/Q1fP0KIz6xhA/0fKN5KgqNxg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=QGXDq/4b2g4WIFc41Mr54pg2NYnIIdei19p4tYG4TF6RHdi1OOQ+R4z2hQWqihD7kVguvLtYNrz
 a402Xqa1rJCjYvdh2SyGOnmRXNXzBZS+bC4N6iblmJPMI9sIrmhQqCX9cxL/bTbfZlFF04RO2tWqT
 aq8rekdsGcU+DjGCrdtmNN0AowmH9UzIS/PZsagt10EKb5i0iMNCRRQWiOIIiNHSC82E2vg6OOB1K
 jpqmxfXyJ3WNh7fii/Cu7InJ+Sxg3WBfdSIW9MN8aS0KwfZHiVe9eZFGeIObQ0i05MRfcTP7hgeCE
 1gLkvQDfBW/Qcma1euv73AAKVg/LZ70lt/yg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154390; bh=jwggohjzecODWzpk73ooVoBdw3kYZ10syf47NYcRAOX=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=jkrLYuXGyE1+/xcIp4to5/NySmb
 DCXk8rCVhvrb/IKpwi9aVnE9LZlKprXocLdjXab1leN63ReNIIIZQOes/mvkdjJjMjpNCeArfoB/P
 XGx2VSVJ1sQSqBCzmpbxwYCWwbi4LTUeVtpepKVtBdr6rDJzZ5nRb476FEeWyZN00kX1wRtLG7KDC
 eL1pQ/bfLp1vNlAym6z4k6tv+bx0gUkyXVZOv8+6ZL2c5bJpjCt3jN6fsYpKkp8ih3ojUf6jO6mtx
 5w5whiwmZ3tNcCY/U5txBV4AlqUjI2j+XBhDxvJpwtE0YyXtMNdmz8fopXF3kRqpmNVKKW7W+3FHW
 0ogN00A==
X-YMail-OSG: stVW9EoVM1mHGs1pHDcuacc0MDQK_C9DlqoxrzMc5uix5jGvaCqY2N4b1sDsaYS
 FxDSInaZw4_kxHC_ks4U4f1tXICadEwU843I.ef.8ioarULnDhv1u_QnkHUCc0iWAKytaLjYd4zR
 LPwSZpZa11wNBDMHqJhtHsp1INGoD7yp8loFcxJgh9M9TVFWlI8ysM1JJaobLmi1HgvLbqCj2j39
 45gVyn3GG4KOZU2NtVVPnpP.biKQJnHZYahbhXhazwkQoZBgUWsS2UltKugtitvAEX_LxHa7pn16
 xpc6YPpGwZ0GKC7oWFGtJ0Vgbd411568ICXsQDri9y_YX2Gs93D_LwjcKYzjC8BBqYQkLTL45Acy
 3tsHrKxSeT5uE_KkycvD2S9Yrddd.iTkJEk_AMdUYa6KertkC6iBabLJnEDqIxT714XeuDvbQtKI
 x_qf3JG5ltu6AGx5TERnrAa8ugR9McgNBCIyZ.njCyJWWMfHmHEqV8KgRLyL4SRc5RuP2bPnBKi3
 x8CInsY6eBLwxtLOJMP59ibDCtDtnnt5gWC4IvI7i2ZI6cCIBzUCWrUA1Y44QCw73lE8XkUPW0fE
 mRIEfFGu5on_othCvvICcNQySaDQp32K_IoY5oRoQ4NAIDhC8pNUaHoujxQuLnK2uQ9bTYzeJjjV
 oJhViI2uoKStNnyAjX2KXZ529vq8LDviPgpxKs.QnYjgy9NXJO652nUMnU2gyyYCW8JcP0nf7U1j
 wu6icoJWsqprojxJLkB9LiItPJSWhcUBq5HBWi8h287eLwbwdhvvHEL2dBgFr4mJ0y7gqJhW54Na
 eg2tB6mkbCPTq0uOAeEFS1f2Ws4YDa7J_R83wpIpN1NAUTh5frmK6sHF6M5gC38Ug6XlGsz74ySv
 RLZbZy1bC6XgkOmyXUuCZMqOMmrib8gfrJw8LOSLDCxHoRMQNVBLUN1ZmebB2yT7nUfs0SvtSNVz
 uUl6ynVUxI0gtaZz36qBQSlCs7LTqpAppwjumiC96wl2rBf3FmWmu29W5SAX8UMU3j2.1Yh3FiTf
 bnCW3OY9tTeen.JaHfkUSJDvQGffIlV62NjFfcGjkhmLfEFBvSOSNNMC6ai8O6TduRsMHPH_8QO2
 C4Ago4iNKBaFCM264VxSet.TVGAWFdohHGjXXFzosKtB4LHiXWuUA.axfQsD7iYnBku8_n.RjBbC
 .ixJzFnccp1G9sBp2Ym7Sc27.HY7SDiKBwTMVOh1kwVoiqMmZBJ4jbVMQ43KHFtz0T1XwYezvAzD
 sY4Y1YTMTKeuodykOhYJbJ4Z82erRdSojru0vXZb_KRdMxED2KUOxVBBk3BUTXMJYwDoHbDsbPum
 kgaFJOysodUno7Pfqe41ojUT41ifQTRI2NJpvn._ITo7BmRQ2aRCIJLhqO70xLnVJk8kmBHlQ9ym
 dlGTwfk7AM05RDd2G4jlwfgGpr3C6UImYkG5eliuZTmZhwawikJtlF3NYxozvJmsDhqJhIpZwAsY
 fJVogxENGI33txvmihVTQ_l88uIoO1YVy_noepnZ7J0OFylwuEZrD3gYWdHYHqTUVG8XDalPxNd6
 9i54AuGUi8pxjYWArvOw3DuiWZq7IF.jHgfpuIVaJKS3DstRDSDazzezYqmZWhRxw4Zry1HS2_B_
 LRDw8VpO5OL8Le2ALCA6D3DxgFNOt9aonbTJO99SWirKOZWYtkmN2GaHk1wwo7StZ7O2r5_DREJC
 fFWDbIdSWduXPC1jkpjtDCDqrwDeM8ASBYfvf0uDOdlCAkWXta_nH5epzTgPBkRN.98xRtxu888J
 cTMtjGYfmfeGttqDpT1yNCMukfSBGwPYo_EIpacrnwEbIjD7R8QtCbfvVdCuyVuoXitL3FeerDs2
 nmWrtpLsVLI7cl4lhvmKQC_JSE.u0svpx16IGqkc4uCKlCJoC0PM3l47lNLCsLNnJD_HF2nE5GeH
 LHSOQeqZDz6hAakIqIJ5UMWwAZ1vX0ne134rCIiyY3EZVSDnvZwGoyEKkPVIAHnpVZ5LCuSUxAoN
 SSaJKL_3_mHddrbRw7zihZ3D1_ciNzJCTycGM5yDS91D4xV.m7GbRM_2iwqdzt5X8mHILlkjDNY1
 xLw1WwEK7ZmStFcyj_wZRp1QMHnxxW6TjpUtWSKXqdZNMGqM0GULH3fRlvvl58B1PPvoTI1VyPgm
 J9esuT3.cc1pwwfDuYvLgqVwFISRob0nAqv1rS7hd0q3U8T2ILHZq148hktoZGO2LeKjiMxCtTd1
 IJnLJR0QZoDumB0g2CKypT4FcYyomaDuYLgr9fdZOJu.Jhp1ejczfqdsSndh0zUc-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 6fd5b30a-9bd6-403b-94d9-cae8f9e244e0
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 09:33:10 +0000
Received: by hermes--production-sg3-5ff9d6888d-cf5wf (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID efc9050a4d651135436c58886ab7d880;
          Sun, 13 Dec 2026 09:33:08 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexander Letuchiy <asalde.le1@gmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Date: Sun, 13 Dec 2026 15:03:02 +0530
Message-ID: <20261213093305.1123493-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DPr0baoT_dxupIABb9rM33mA4kCWRHUej7-HB30A1cXO9eltkuCwyHPPpED4T3stogsDjVxjudAxpYpq0jciLKjzrm0WSxtwX3StBJ7UfnU=@protonmail.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com> <20261213-aries-pinctrl-v1-3-1fa6a7131699@yahoo.com> <DPr0baoT_dxupIABb9rM33mA4kCWRHUej7-HB30A1cXO9eltkuCwyHPPpED4T3stogsDjVxjudAxpYpq0jciLKjzrm0WSxtwX3StBJ7UfnU=@protonmail.com>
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

Hi Roman,

On Sun, Dec 13, 2026 at 09:02 UTC, Roman Vivchar wrote:
>> +	PIN_FIELD_BASE(0, 7, 0, 0x0300, 0x10, 0, 4),
>> +	PIN_FIELD_BASE(8, 15, 0, 0x0310, 0x10, 0, 4),
> Why it can't be PIN_FIELD_BASE(0, 233, 0, 0x300, 0x10, 0, 4)?

No reason, it can. The mode, dir, di and do registers are contiguous,
so in v2 each becomes a single PIN_FIELD() entry, as in mt6895 and
mt6878.

> Is this a downstream driver? Please make sure to review downstream
> drivers if you're sending them.

Yes, the pin, function and EINT tables were converted from the
MediaTek downstream driver, and I left them in the downstream layout.
For v2 I'll go through the whole file rather than just converting it:
merge the per-pin entries where the layout allows, and drop anything
the upstream core doesn't use.

> Take a look at mt6797 pinctrl (with recently merged changes). It has
> more readable table.

Thanks, I'll use that style: range initializers for the pull type
table and pin-name comments on the IOCFG entries.

Thanks,
Venkat
