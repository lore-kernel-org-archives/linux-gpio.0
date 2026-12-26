Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308510;
	b=PkuTBFLxPELu+cZ18aPz15UoleQm20UxqS+GjlrF1pVdqQWKg2kDbiD+vW/AL5LsLtDH
	 defgD+Raqkb6g5ytwzSXmPU+HuC0QTczKlAZH/CnPowjEMCdxXYI6MlaCloChlJyDnS2y
	 Mc4jSIKRjjssnEPpWChqxX+2uB5Ado7elYkqDVIK30E5cABHcJhsZYZ7rRq4K9hNAS5vD
	 E75s0UMxngjbXDEeicsY5/uOSbERRhOPRoIbBxtssjfwi/BD+ElinX64hDhYD6mc8PLrq
	 0AcSAUS10IQtvgJkoroq0JMZ3pBtLTWmso8eGG5viy15c7YP9QNaYmvb4rYkg/icuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308510;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=01gJXVnyPl+CFSmMWg8kRshd5iJg0hiiIpHuUGzc9Gk=;
	b=ErRCBHoSwu5AR6kkwz7xRozJCJdRaGEts2C5xy0PB8/VtSC9CSi1AhJPHmqFqyLWtgze
	 NT3BbLXNA1RmS+wHtwplnTUigMWi/U+ql+B9GWHaF1kVZfhKORkS3ZOzj3Llp3Yc+Z9K7
	 coJZX43AGJFsQKXXoLhiVw1Bw9AIYDYpflDLP1szDoeYf/9R2rsYqfjGnhN9XSQSg0dRf
	 rkeRrZqaSObhhYb2XRlChlRFobuRhKQkmCqnfD55hiFY/Y3f3pf5XiRTb8u2MWFUlWn3O
	 mMMl8IaCPiihgDhwSWLqEGyYGUVcGm14vltcHKVGnYkovwCRTTJCbXNe5VmVPKPI98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qMCzD4fV;
	arc=none smtp.remote-ip=91.218.175.5
Received: from out-5.mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1121606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 18:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1121606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qMCzD4fV
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=F7FYvMXMdqxOjex2p2Lc2xAxo7ipOS5Vml2tB0Ih+AU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798308506; v=1; x=1798913306;
 b=qMCzD4fVs4yumiFJL7TMzFL1KTcSWxz/ZqGS6rf5701o/6ZhghzFriOWrSdln1dW7nQfqbui
 XP6VeA9o8NuTaxC+p/mjnA+Ex276R0H0bIS93WUeQkmHC2XPkeerJ7ibO1JV26xvx/XOqeHkRie
 ThDir52nzWXY7QGTxis3aqSo=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 02ef26a5e8d8962e;
	Sat, 26 Dec 2026 18:08:26 +0000
X-Mizu-Trace-ID: 02ef26a5e8d8962e
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 19:08:24 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 Trijal Saha <trijalsaha2012@gmail.com>
CC: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/5=5D_dt-bindings=3A_pinctrl=3A_samsu?=
 =?US-ASCII?Q?ng=3A_Add_zuma_and_zumapro_pinctrl_compatibles?=
In-Reply-To: <sashiko-outbox-289107@kernel.org>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-2-trijalsaha2012@gmail.com> <sashiko-outbox-289107@kernel.org>
Message-ID: <A0B3A0FF-F1FD-42D3-BD93-A82ACE4BEE0E@linux.dev>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 26, 2026 6:04:54 PM GMT+01:00, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [Low] dt-bindings: pinctrl: samsung: inverted fallback order for zuma
>  and zumapro
>--
>
>commit 4d700fe730aee4c86ceab5a41e3c836d5a962dc1
>Author: Trijal Saha <trijalsaha2012@gmail.com>
>
>dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
>
>This commit adds the google,zumapro-pinctrl and google,zuma-pinctrl
>compatibles to the Samsung pinctrl DT binding schema, with
>google,zumapro-pinctrl as a fallback for google,zuma-pinctrl and with
>clocks required for google,zumapro-pinctrl.
>
>> diff --git
>a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
>b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
>> index 7e49ca7b560a9..b2c2587d5971b 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
>> @@ -34,35 +34,40 @@ properties:
>>      pattern: "^pinctrl(@.*)?"
>>  
>>    compatible:
>
>[ ... ]
>
>> +          - google,gs101-pinctrl
>> +          - google,zumapro-pinctrl
>> +          - samsung,s3c64xx-pinctrl
>
>[ ... ]
>
>> +          - tesla,fsd-pinctrl
>> +      - items:
>> +          - const: google,zuma-pinctrl
>> +          - const: google,zumapro-pinctrl
>
>[Severity: Low]
>Should the fallback direction between google,zuma-pinctrl and
>google,zumapro-pinctrl be reversed?
>
>zuma (Google Tensor G3) is the older SoC and zumapro (Google Tensor G4)
>is its successor, and neither compatible exists upstream yet.  Per
>Documentation/devicetree/bindings/writing-bindings.rst, fallback
>compatibles should refer to prior implementations rather than newer ones.
>
>Having the older SoC fall back to the newer one locks in an inverted DT
>ABI: if zumapro-specific features or quirks are later added to the driver,
>they cannot safely match google,zumapro-pinctrl without explicitly
>excluding google,zuma-pinctrl.
>
>Making google,zuma-pinctrl the standalone compatible (and matching it in
>the allOf clocks rule) with google,zumapro-pinctrl falling back to
>google,zuma-pinctrl would avoid this.
>
>-- 

Makes sense, will fix in v2.

Best regards,
Luka Gejak
