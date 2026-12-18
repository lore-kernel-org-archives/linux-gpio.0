Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.241.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598996;
	b=x0f55LqqijlgMtGof4cIB7v6BWWKYurJFWuDa+36qt+itrGkrb2uWrGiyK1+mIrwweDZ
	 HDCZxM3JXDW7rxvMrlFLJIhcWi8glZqbBAJHYyRYq/z/mp50IwYpiRhb4453wh+lgDhmw
	 m2ZJAH3xZtMBvQctKRu3ZWUL/5AOZFuE3J4FNTwPtmk9eImQ3dUWBlzXNswdAInsDpUsr
	 8tCy3bdjsG0RmQjUklbdqpkZcqyKf9v4xdCuaSDIQ2jYYj5TZaQiontas6nx70euxqCwv
	 wTapbYc1IW6GtnD2WWKg7CenF0Atr7x9Goj6liNq2s0+OkomnzzFfrbBY9JQ3bggK2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598996;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BdloZxhCUd3CMb/56bpEJFHr9xpw6UwL3BFpA6l0Bp8=;
	b=NyLCCFd2HzZlkn/7WbZXrdamoMWCFJQrs0daxjygPWAyFMhdkFe4r7qDPDWUlX8gOpqI
	 5OyuuG8E+DREGyvAiXedk/breaGwkjmGM35nW7DvAb093wd1Y9FU8bJiQp+lVf//ws2H6
	 5tzdemzhVU00Gtr61Fr0s14lHdMLpdOzlrpdkA1Zeq3dHQh4oiag0C3fapLpOyZ9E2nlg
	 JzDXk4X/wG2lXbvGVSWqcH4bqbM/aUDQix87hnYinDyUTVfFnyrk8VezU9FuUvxxph8g5
	 TbBsTWCt2lO1jLzSs07LKQRjwFw03lDabXfH/6Rt24XWXaf4ma9ANw6Axyz0RvZoxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=HNcJY2iG;
	arc=none smtp.remote-ip=106.10.241.140
Received: from sonic306-20.consmr.mail.sg3.yahoo.com (sonic306-20.consmr.mail.sg3.yahoo.com [106.10.241.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495C3606A6B0
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 13:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495C3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=HNcJY2iG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598993; bh=BdloZxhCUd3CMb/56bpEJFHr9xpw6UwL3BFpA6l0Bp8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=HNcJY2iGn5w7MWd8vePvO8ExQhKLfQk4Aqkbwt+dJ5wCNMhd/2wGWUeWGX8OdbVhQU76O44TuBi
 G+oQF4IV8lz0VvAimW9zWlsj6gIDLZjn8MAcuYIvrEpggUctsYkkf9C+kbDxiNgStzMJvrm0iFEq3
 ykCLcJ9enKU0fLcDVFqWQWDpflSp/LSIsOL4kuuzuPktW+WYStEhOluI/vXGO9acXt9M4r7anZf4e
 FFXkEQgh2ec3u2gEVp/Wd5XDqlXFb52UzMi/s3g265CnebTHT/ko/Y9owwNgwLjdUyFwpWxUQu2Wr
 GFTan65zVEhR9N8/Gsu2/UilV5ZTsxjc/ATQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598993; bh=BOasP63HaPldzYjAl6ibBUrOY32zJRQ5kfOTqr9yX0k=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=cCDI+3RWdLr1cuAujHFzRzBMYdA
 FIuyxTg3+375eOqan4Gn0j3so0WCFzz+15oOhltbAU+G8Lo/+ffDYZCgxAloHvIyfhKVXxh85/06P
 uv2SDImG5YooHv3hy/L6vB+eHobabD677qws6WSQZkbK9Ld9y+xwNIyhkaF2lNM++oess/fK7AbPA
 7Zd8H77zVLS2OFce3MYWfUE7IJUjVYn6i4wqnInk6GORpt04X+fjGIhRONzwFPOvFUmxfLEYdu9+t
 ZYxs9OmA8iQE2pJ0I7Y5KrFikS02nqghVN6j5OxdCpsmA3o4H74fIEg7vpJzAbxyk7QRkH7I1yH/2
 yGYS8vA==
X-YMail-OSG: nRVTlcUVM1nItUuXQztpy5TJTZVMtemlJG2FGxOZHADfBzQubDdBH7tEDY.a0.1
 s25OJRErOvy7UYHPEisgo5SVc7v0xVj1XJgCTR_lo4.X4bD7FagN4ZfY6.JhK9LsGI7jhaiqMCRg
 p7In0RNFDWokQXBO_EI9svjaXbwg5FSDsczbeS0sB.H.P.zKVPONHToOUeZGEXpkz.mpPjfVE1sE
 ykFuvlFg.a_PqCBqa068OCA.Ih89PRc5ghq_nFkYMMmtX2nqucheyNIFAkfO4Gb4kSPaXSIHf6LT
 W_3RIBIWNKed3.R1HCY0HptvFJme7Jn31D1xImSMYyOebAwlBUnuVPVWWDwKM.1XGOiSUgtv6i3O
 Hbl6ahrID4AMN4zWxAouXvRAT.qXeg3yoxtkDbGW5H7okJdftQFRnwsN2hZTJ7tZE98xMYjvDpGl
 0q.tlmYT0pruewDlFk6XmK5FQqGZVjVPe1UTuE6q_GzxnCFEUJJjJPTSG_M4Ge48DG1DUkn1dPVQ
 HXtIvdpWK5WQrfNO3B9FBcNPbEfhLO_H3tFaKGZpHw8vM5ejhwaSjD9SseT10N1pRWWGhzcXhpnU
 H9twQMTpYjg_kHhQh16KJ592Rz0kC3K861.fvW0lAgzS8iplSZJV3DVQS0JBB8Wk8Y.yL7Wfqaam
 usG1I997P7rE5LQEGXHARhGWbOVyCgjR0A7vo0YgKWnw7TeHL9bwJMEWi87g2eWpjy6El8HbiPpO
 ntnr0C4WIx2Nd6qqMwj2Jyq4b7dpYgttqieHE1F4Sh5Tv5VkgSMSTs9csqcAQefVkS.HGEiFpssW
 pfsxYKRwK5yHtZQTLcIr9.SN6aqi59f07vraf2pT4lAp3_l35ZzVt_TZc3TQd9FySTWTQmjT1DV.
 T8SKZUFVEACbOQSbNlJ2BqvSHXzUdVVgTllwUJEIl23DrzCg9v8McRxhtfLJ5pBE2OnVg3AV1BaI
 RBiQJzz7qsRayfvSVvy78CJgk0yXeU0GTRsCOwEpyZEhw4sBeCVTCnYOvsQHLxpQzWc7plJmz9dl
 UZY4TRf87r57TAaUubJusMgAu3ppPeYbHC8HFe4xpFItb9Z2A3toRQzOpg8kEba0GDSG9jq2N5Mg
 xYS0DZ_tkAgi3vy82UENM4I8MgFQ63gP3BoXr1ahfsFogp27rywIJYSMGSCclwDZmYUyBeDocVjE
 6KQ6PMYMJ8PpjkTOBxGT6WijFxBTRzdsLtbmUhGIeng9vDv0uNtEQzGkn56lopiCTrysO7bOq5ZW
 TgDIaX7D0JRyWwCkOawtOOmzZoJ80M.SuzRJ3ubyK.U_aWQOJlnqJFcuk6sh2UH.ATvvDDLrltNI
 U0hfyTTdfNaxHE0..ZU91wTaQErMx7yr2CeWnduSEJsksI7caV0ta1o9imDAuGWnoedUscV8bF1X
 _chU8Zy98NezTHgxwflilQJQpJek3n.xnpDT.hg_qTi5M9hOwp247MOIicf0C6jeIAsvrn9Bpm_4
 xDTdYcOdkocMeILYt1p9c4l._nWD3ifOGS_ScDa2GPydxnsWOCM5BohLGLRxWtOEV.ANAXeSC0.1
 P9xrWINzQlGM.funv08XAnNkggonXBDkyARity5DKJkJ58ZMZOMqyGS54Rvx2FqimrdpKAp5Ub4a
 w8HUjtbnMItDyEbhG8Uz8sdGCW05qH.AA.yXqGNlET1volac0YEu5ZaOzL0GrGG9TN0ccBxcHz0L
 2kUeqJRpE.Cne7DPxWqtdUcPH0BFQ8MnZHfx7jQ.NwwnHONUt4CKufQN1LlhV2N54QSKHeWY.bDD
 bo7ID0sg8W4StB8qTssjxkhFDN1lct.WUBzAnrwZ8DSHImJL91jtucuFw_H11Lp.Ny3mbH3xxsmY
 QCkLYFvc6fd4Ic8ALyOcS_fvBSocl8uOvAm82UdexTGqut_wO6P_6Zx8M6a0x3o7P5x_njzSbWhK
 S17BSXofd0UxnrqaC4nULuRS5zEIGMimaIkC0voh9TV7rlNEwgOvqq5BHgNmYuZT_K7jUGkMOh53
 .OutlKRQAMmFkc_PJby.K2yUelUAhDeo2XXkXXxK2TuZOCy186F9MpD_YTpCYSr9hXZ95O4rXK3u
 .ntsSVwXSk1p2T_aX9cyGYgqeyNmNifyyfuQvBn1LGRAR.AI4XOxtCe3iEAUFZ.jANKgILQQVJ4c
 .2.rcpaWrpWeL79TDXZOeRD8mRqV4r8IxyAqsuDsNrUiBX1QTDOG8xqzDz3YPMjidiZcxxw1wGWT
 FQ7VI.wMfcWDEvACPM1Y3eJmVi5dYVvm6Se3.FaJ5fpMKeg--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: f85a1c07-597f-4332-bdc5-e0ea5480c956
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Fri, 18 Dec 2026 13:03:13 +0000
Received: by hermes--production-sg3-5ff9d6888d-rrvs4 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4c875cfbe50d221ac99d88f2ac75a33f;
          Fri, 18 Dec 2026 13:03:09 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexander Letuchiy <asalde.le1@gmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Date: Fri, 18 Dec 2026 18:32:59 +0530
Message-ID: <20261218130303.1231189-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com> <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com> <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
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

On Friday, December 18th, 2026, Roman Vivchar wrote:
> If you're referring to vendor downstream driver, please use a Link tag.

Will do in v3.

> Perhaps use module_platform_driver like mt8163?

Yes, it's tristate anyway. v3 uses module_platform_driver().

> DRV_FIXED, it's not a real GPIO.

Right, pins 234-244 are EINT-only virtual pins with no pad behind them.
Fixed in v3.

Thanks for the review,
Venkat
