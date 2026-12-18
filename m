Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606105;
	b=YnoZ3ENa5LAbb7dRI9At6qQCHXpQyri8D5CEjhleY1OX5w9NBadMd8qKLYxxPe5LJUlk
	 LvJllBt+Xawg0r3T1GG4WYVdvN3EILe/gD92GhPPJFYlQMPSNippYjne2NS3JmdMz0H2K
	 2ab+Yeu0Davrb83CUM915gd8LqanDK/NaPUKWGNvXasl49fGrs4w0eUTevoWRvvTmpl9+
	 aUpGcZKerC9BlLt946/nw9GjH3lmj4p+tD1Zf2jCkRlORpCdZwVkHmJOySG5O4s/f+KlB
	 TZmc/mBR2YMD6UxxMpGtrjAivQ9uIveGGSKf20fPuxPMAgnCwyPkVbPphvj6z39uphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
	b=J/aarrjg01yAG9ryfTxnFzzvS19eczcvTsPKHt28DqZ8+64LSl7Nz4LgqAepR02IsRC3
	 A+RMgKdeaSyBI6sw5mHAxOXNk2OgDXvu9i1YQAeK3Zhol5PcCE7/FK8S9ApaIN8AnXKpa
	 wQAOyu6o+rjYDyGZtTwJ5oTC9DWEgslRpBvl20VpgG9D2rYYpVyY5IL5pTXym6h/79ekK
	 rFjTUdV33ihUhCfTkex72EdH4q0Y9ku7dn0l43ra8zXM+4ROq6D5xVC8ayRXPd+XmnCdh
	 /jqN5B63f+K4PeeLiuX8kZ9bBJgEuPeglaLm6CFCHdPFeckAeY0s5KlvqTLiyH3bDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NqlEjMsK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFA2606A33D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 15:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFA2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NqlEjMsK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc5UQ576997
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 15:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=; b=OUpmrxqWNTxhuW6r
	K2W8twy67zoE0A/M++gy6SnY11RdyOrF34RGGDfAuOhaKLQBi65bCrx9NayMrXq+
	t/DuW6UQ36MINRxnyyBcgw+6exgzwkp/fVlK5FVAM4+GyJieVWN714WwxNS2moj4
	TaGo5o/wn9pTa6Hx4dnG30/I1OUr99dB2/unoM4BRRom0Hur0ng8kCeAVLUENb9i
	z2tUOy/Ja18KnEp2g5si1LSujrGplIuIFpGS0yhaqX1vAz6PLDGiPoHy+HlRjTaK
	1ZfmdP8HfXoT/10XCLD4zulxK6pfsZzdN/H+25EJoToNZT6HP/rwoZhHoKCh0luL
	AQtU9A==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0gs3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 15:01:42 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so134903e0c.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 07:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606101; x=1798210901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=NqlEjMsKw0GzR0RmMwz/WluELglVIRl3VR9b7crVS/jG+GsI34O5BMM7kGzjMen0MN
         rZ/Jel25l24HPDOyEh5sCIjwm6H2hW7QTiR8ScD+zdHY5QIFZg1KV+4jqCWMWdDoklS6
         bEX9sXphPg6q5L5Mg7vj+nW57gHY4pX2VbVvcuy5LYL1B+9e8Aje3KuhOoQn/v/p1+qr
         X8kU+QLtrNhJwu0xdjOCU8oH/QqJvHy7HBVOldTUVSzPIzx+nJvO39+E3ZcWvJIAEwKr
         kh4pWIuf8g2duKfpSxnYri66eJUI9k96QTLn9zhU7ULDvGR1MnZ9vQSSXHnDyLUjO8Fd
         zUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606101; x=1798210901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=hMpXHZH6q6RH/AZs6FoV3BuRhX0EKKXMFv8Cqyq5Yq8dYUwu4EaUrI8tQTZgpsmfaR
         +oFpWHbUdoXAbGLERL3kgw/+4ph3EdChKjR9IQmWbsaY9ePnRNLur/lp9lSv1v9h/VsE
         oJyWs+BxjAcfxdMdguVDxr1hwxoE40nZuoHbf3cwRFYDI7agVngxuGx5YDGlZAEfP+MO
         JSPXjsn8JsyQI/Jwxoktf482HUagEERrLR1EDEavCgt0MJ55AVw8iw8iScvYMJeWYm6Y
         QeKadSHUitmAqvPDBCv+CzWiEuLt9DM5b2SJyv3LnavmQLXbmz4fAX58j52X4Prfs+c8
         g3fw==
X-Forwarded-Encrypted: i=1; AL+hErGIEyJIYR+LwOrwAAAzeAJH62QIjDgdsoe4b6my1bN9atCKcuYMiSTUrLjIVxWZDFDQYI5qWMN76PGI@vger.kernel.org
X-Gm-Message-State: AB4q+uGC1AYnDRsuz/HOUwJtWmju4amVan5ZDkqNsXGmvQt3c/NDn6xD
	Mkg+x4xVa0F1d3T5Ci2fxnpgRwv9EypJsqVkJHQPDTwxWMecHUNdL/yD+gPIghiJJpivtCwfB+T
	HdEZBynYNByomj/Cv1PcSsITrgCtfDU6IGS9yyZugmZzbcVH0lHk+nr1CQqJVmFeJ
X-Gm-Gg: AZFdTZduKabNFQ3vKDL11GeaJEvwHoEVgrjpM2Xt/Gc9qgwhv+0K4FiA3LW2ADMCLWi
	DZzh8tdRsaojJSjLhy8wxwhEAI0mMjn7ssmIpQv96oWU5frE4E/PnK1jaeDF5skn76Dxvk/gXUN
	sjdrmUiMqSDcIYmdgSsDjBUxi7trKOD/4+h/5V6/jUpM7a8W5fASGXd2MbzmhnVL5ajq11DT97d
	dhRoewXIzNXrxzsTzx0feML2n88WcA1An+Ntj57SXU5hm0YHOr6lPXX4EaXACQ8uDD/ee/t0YiB
	hshkEEnLjCfjg08RnOTXgo8Q/nzPlneKdNqbdSrcNd+3YeU8TiQn1RCzGaIJxWCFHqJkxG+ElOQ
	4mqDzkNnsw2lVIC/rjsDqSoaWNY+NwGyOelFUQ/Pk7xTLuZXBy4o8AoZGlKWA6X3pI/rOsO0TPf
	eo/ZW4iQ==
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988230137.1.1797606101266;
        Fri, 18 Dec 2026 07:01:41 -0800 (PST)
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988101137.1.1797606100494;
        Fri, 18 Dec 2026 07:01:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm2507904e87.49.2026.12.18.07.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:01:39 -0800 (PST)
Message-ID: <084d6fb1-a671-4e59-abf6-7e1cde2c195b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:01:31 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
 registration
To: Peng Fan <peng.fan@oss.nxp.com>, Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou <mengyuanlou@net-swift.com>,
        Andrew Lunn
 <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
 <axdRgpptABbVUdj9@shlinux89>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axdRgpptABbVUdj9@shlinux89>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b254ad6 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6Ci8Ao-O2_WJugAtvMEA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: ixRkUTink-x2qRvOu9rRpSYbu8UtMxzU
X-Proofpoint-ORIG-GUID: ixRkUTink-x2qRvOu9rRpSYbu8UtMxzU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfXyiLyOoCG/Wnm
 qzse+jNkpaMi072YM2XulhLNGiPEgaGNWy308FUwB5i/WJ/RpIcu5R0xl7oJQP05cHcx+qFsOFg
 BhY8ovcMXPGKpoZxhLOoKqCTOVy/LT6cVdWcoyKrN4L2y6ZeirEwURqgASrq14HAQRqPtUItMAt
 J+AHJuMP2e/0TjpQDJc0mNA/TGttJNaLTiJSC58MUR+KRfuX5J2e++foCNROgar38XIpq8Zogxs
 s7uqTA5pdvuKAvxYD0ISnNr51XDd9MEmgRiS1Sx3Ly1FmLKCs/dHiwUB7MU7OsReAV9re62AIN0
 TEzRzydu5GUBckSe8ePtuRVsBN9k3JNSIgYO1fr/l746UiJmP0gdG+0iTGRaE4u5kFZtD4wHCNC
 eiklfEJugl4wLisDWiLOaZBFhUh8i/HIe9bxRKugiEQQqP1taoTZoPMzJWVTvmpztbBxeWu52Gp
 7hUb4kyGjjtnGTeMY3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX3b1xQor3qQTw
 XIZtJ+pZMGGaeg0gddDP51D/v4qv65B0sb3vvDRa5LVkjwZ+pAameAVekjIlJhI2w2Mj8VnH4D+
 gHN9Tis08zhXc1zqWAx3g7UyM1KiSsQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180059

On 12/8/26 1:38 AM, Peng Fan wrote:
> On Mon, Dec 07, 2026 at 05:40:48PM +0100, Konrad Dybcio wrote:
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
> 
> For the SoCs listed below, there is no runtime for clock generator, they
> are always on when SoC is powered up.
> 
> Not sure whether there are other benifits.

One thing I failed to emphasize or even mention was that there's
added (and perhaps unnecessary) complexity in the clock core stemming
from device-less clocks.

My intent was to get rid of the cases that we easily can to shrink the
number of them, and to squash the remaining ones which require more
insight later on.

>> struct device ptr to enable that.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>> drivers/clk/imx/clk-composite-93.c | 10 +++++-----
>> drivers/clk/imx/clk-frac-pll.c     |  7 +++----
>> drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
>> drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
>> drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------
> 
> For i.MX8M, seems composite clks are not handled in your changes.

Right, I asked an LLM to start with the trivial cases first.

Konrad
