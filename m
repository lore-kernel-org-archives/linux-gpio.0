Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642877;
	b=Xrae/eddxbHVkAIIQc8JEU3OAQw1PymmO2iN8nwcyJoRjnjFszlIg42NYYLdPaQZNydh
	 vuQa9LEHK/ZdqNUGhpPpw4fWXBsgpM7EPVWFNz3q7YfnO0SrH1uWNVitXg7aEFDyS5b1X
	 1C0TSK3o8qnP8WcDFFCIFbkIYSvPWkAe7yG9C5T6N940wYwhLVQohkVxbGWEqsQpUxIeN
	 bT0boG1X/79XPTEqFYoyKUEpFrW1nXAWI6mgzX3FAKflJ5Elxda9bui27Vg5zVzYiJQWn
	 uleqRlBRyfZeCCFIEMo8hqYXIaFzdRDjj7dJb64Rv21QmZZEHHlYlGDLIX/I+wdgs5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642877;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+c+rGw1cn46JgBtzl3QyGXA+89O2o5HWS6wK0rvVlVw=;
	b=rHZA9R+OUd9iZc8M35PA3an608Uk6T3a3/7VhkHx4DCrL4d1KMiqSo4BTD1uXQzf8LSk
	 0ROPGTZg7VOiNe2eUX47k1YeRomU3BSybWMT0KgrPB5ywZQnyMVaQ0X9vXXfm1WdeCBGm
	 mAcIdsdSsxEsnHLvVt65yHilPn45hvYrr/nBIdnFavPPUkbQ3y8kmakXiUXrIMpbigifI
	 CqZIvrR5kZN8mPohlXPb4HxSKcUK9xKHG7y9SI0FWDsskQADXlGPfJVdmQnatA4VLij0r
	 YgMIhvcPP8J6RkcJJhawm6HZk+O3OTJcM+V6uI2aJ/lK3ys98iAqANyszq08ohT7qtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aaeon.com.tw;
	spf=pass smtp.mailfrom=aaeon.com.tw;
	dkim=pass header.d=AAEON.COM.TW header.i=@AAEON.COM.TW header.a=rsa-sha256 header.s=selector1 header.b=ieR14RO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.17
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012017.outbound.protection.outlook.com [52.101.126.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC02F606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC02F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aaeon.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aaeon.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=AAEON.COM.TW header.i=@AAEON.COM.TW header.a=rsa-sha256 header.s=selector1 header.b=ieR14RO1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtcHqddA271zPRWjW8CUSyhy1qh4kerGORF2iVzkwhUoBkqqj3vD4LpodpSwV2nvEhOd3LvyoHwoz6GrO64pWpIJ1r55ZPIubzC1GraFhr55NkOMVeF+ui9RHY7McrOu+AvHXahLnGNc2nrvG7P2uGfdm9F40hOyNeHh4TgzKCefsBBmWiPph33SpwhYrw9IWVgaIi9Ql0MU2i7pCeMWw9ej6IcjEx6YZICY2+PrjbceHiwV22e22awKtblSzbcDyU0ToAJj0lFsQh9yQYReJnHWYlT54eCWaqfP/Jq+xmTMqTaVqrS+FeTTItzduTMVg7LlY7p3yXqazDCzL9WFQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+c+rGw1cn46JgBtzl3QyGXA+89O2o5HWS6wK0rvVlVw=;
 b=FVTyO6YhZNHYcS/33566kGa5DLbwdQqK3IiCeLr+tAz0j10ImI3K5niJHgqiglsKG0DthE3ABtCD+nQ6v+7G1OPbEuQ1CJqAQweIoWVxWEtfM3YljhOrVJ9YrGuxaJO5pW1D3QRfMNfcam796YtGprsSZOQ4Mz9LJarFJFpkFtmld9O1q3skwtMMWUMIvrGoyUkjgy8MtwxA5CFyJNX5XKE8aOvoqdI2HIM/EQcs+joNau2pM8yBvE6iCxxPVlpwo5KU+BpTyW0X4N+e+A6ifS1n3KNwpuhGb1+iaNc+5hG4IsahzW5cowYJQRrtziyIvcf1BoU6hcC8Z54iJG4Mqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aaeon.com.tw; dmarc=pass action=none header.from=aaeon.com.tw;
 dkim=pass header.d=aaeon.com.tw; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=AAEON.COM.TW;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+c+rGw1cn46JgBtzl3QyGXA+89O2o5HWS6wK0rvVlVw=;
 b=ieR14RO1LiYyABSeNHHbfWdKIpXDJeeVp6mVc4S+6Rrj52RCDadahy6VV3Xt3eTO3mRzoT03D1pOl0YBRq57HN823RGQ6Ij+X2BUctS7yjS8rnUPufU+JJIvBS+mAXWz0VUL+68rjNIe64k3fGQVA6aKWhTIHfWcJDDsJU0pR9s=
Received: from KL1PR02MB7239.apcprd02.prod.outlook.com (2603:1096:820:127::10)
 by KL1PR02MB7091.apcprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 11:27:51 +0000
Received: from KL1PR02MB7239.apcprd02.prod.outlook.com
 ([fe80::2d6:2245:ecbc:ca26]) by KL1PR02MB7239.apcprd02.prod.outlook.com
 ([fe80::2d6:2245:ecbc:ca26%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:27:50 +0000
From: =?big5?B?QmlsbHlDaG91IKlQs9Wt2w==?= <BillyChou@aaeon.com.tw>
To: Thomas Richard <thomas.richard@bootlin.com>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
CC: GaryWang <is0124@gmail.com>, =?big5?B?SnVuWWluZ0xhaSC/4KtUv28=?=
	<JunYingLai@aaeon.com.tw>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>, =?big5?B?SmFzb25IdWFuZyC2wKSvqk4=?=
	<JasonHuang@aaeon.com.tw>
Subject: RE: Up Squared Pro 7000 (UPN-ADLN01) broken BIOS?
Thread-Topic: Up Squared Pro 7000 (UPN-ADLN01) broken BIOS?
Thread-Index:
 AQHdEEdyeHj2H5neCk2cagLOPz7GorZmd4OAgBRGIkCAHBwdcIAAN80AgA+PiZCAABc5gIAAADeAgAA8XZCAIx5uAIAECpOAgA0NXqCAdyoF8A==
Date: Mon, 7 Dec 2026 11:27:50 +0000
Message-ID:
 <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
References: <alAJJr5ATEZdHBBA@ashevche-desk.local>
 <CANYHO6rgn19uxjmc+1xv-pmadZQ1EaePmwvC3Kfy-E6ckwcYqA@mail.gmail.com>
 <alC3Kc2BcjkmUVwV@ashevche-desk.local>
 <TY1PPFA4928F5D95D0BFF5F087E44F8B166F0C02@TY1PPFA4928F5D9.apcprd02.prod.outlook.com>
 <KL1PR02MB723976B817F54AEB9785B51D9FDE2@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <anl8TtJweGgob1kp@ashevche-desk.local>
 <KL1PR02MB7239DF2E12270CC4B58F55429FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aoadazG84iGSWCuI@ashevche-desk.local> <aoadmbnFae8C4y3q@ashevche-desk.local>
 <KL1PR02MB7239A0882DE535296B4ED5249FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aqRF9CrO42-_nwMO@ashevche-desk.local>
 <034a8506-f158-4fe1-af61-ff821744a63c@bootlin.com>
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
In-Reply-To:
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aaeon.com.tw;
x-ms-traffictypediagnostic: KL1PR02MB7239:EE_|KL1PR02MB7091:EE_
x-ms-publictraffictype: Email
client-request-id: 0f050fe8-0962-4089-a7bc-2f7b0ecd00b9
request-id: f0d367f6-8841-4d1c-55d4-08df5455209d
x-ms-office365-filtering-correlation-id: f0d367f6-8841-4d1c-55d4-08df5455209d
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|55112099003|38070700021|10067099003|261102123227099003|56012099006|261022113327099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261022115727099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261021133027099003|261009221727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|4143699003|11063799006|6133799003|4133799003;
x-microsoft-antispam-message-info:
 GHFGKaCI/Ewf7VshkohBGct3feXndt6txst8+nq4CYkNoVYxIjnSRUjUCJXvcZ0+AW8CuDYLXDJ50Jjl6MXqUhh2Bu2x8R19yRE6GD3jrHtBtvDojGsRrRqU+9Jb2IFi2JgV8e5QNOKcEB4E8zeCefehHna2OFQ9Pj+TyxEYR230099HSsPvKF07+b28jSABJ3Nb3hXxL9FES92TWl9CiFLWCgNUwUXtuWVRs3X//6BoGsfzERgPqawYF5aXuQ3wAR0Me3v381SIfkz0JB92RHFV0IhjCYPeu6+aFrlg0jyv32eZkHVQfzu3W82pjGMxLepTe/q+CRz9Zdi4GfcqQF0i3JEjEHaBnpe4pNWY57AXxcBrj3OngljdHWEO1Nrh9tf69t6izNZXavUCElooa+ahIigMguBgrRwW+7JleU2jbH+ojzZYLmCzdkcj/qoX9KSek7jYJpMVwVzsOHmSovZ8LdmEizE+ymtDoEDguzDb09GUznx9mlIJ9xYm+QVv9Rgi1PfYw20cqM5LcDmA8Ya9eLVD4IiAJ05YgYo4PjZuHVQtStaXa+DuX1jxt4qrWYok+iQRwOME9/MeNNsR5Qc6rFokXDSw582z3xxQrLmhTY6lb5VZ2cxYDp+yughVnuN2gIV4x5tA5KLfTsgpYZlqhbQlZUHBHZET8VXQN+6PD2cn4xoASvuM9i2Z677w
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(55112099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022115727099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021133027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?di96MjhKOEJIUmZjS1ZiaXJOYkVvalozc2lEdURhRXdiRVBaRjdrVHdKS1R5ekY3?=
 =?big5?B?TXlzOXFQSW50RHh0VFZFNENtVENnejFVZytrRkhUVlpOd3RxR1h1ZU9vZ0ZORTJz?=
 =?big5?B?U2kxcUNiQmE0UE5IdWJkWkYxNVQzQUV5aFpwUUl3aVBkR01pRWhWY3RNa205QUZ2?=
 =?big5?B?Rzlkc2lFWlpwOVNjZG5hTFlMdy9scmllbWRBVzdxTmQ5NmppOGNQNmJaY0Z0d1o5?=
 =?big5?B?N0Zxam01c3RGU1IxVzE1VDVtMTlmWmdoemdxSGFVYXNZSTA2NHhOOW1CbWgwM0N5?=
 =?big5?B?WjdNaHJqMGorQUY4ZlNibmNJcXZ4S1hBRHY0WVQwKzVPSjBKYmpkZGkydFlkRit0?=
 =?big5?B?NmptSU82Q3hlUkU0WUtlangrTWdxd2xTUmtpT2dVYWlDWVhmREJvaWsyVmJyYllJ?=
 =?big5?B?RG45N0hwVnpqeUZISU9IcnloU0U2VXl1T3NUN2JIcEhNSmFRK2w1d1VZbWdVQ0Zv?=
 =?big5?B?U09HZy9HTE1Yc0MyelMrWTJlVVl4VTlTOWwwL1NpNkt1aVIxbHBoWUtCcDR2MlJS?=
 =?big5?B?MXFNVXBoc2hSZWxmK2syQ1J3blJpNWF6VXhjdFpXa3RlczJtT2dWMmxkVXVYeWZj?=
 =?big5?B?LzgvNHNIMEdIYzdkWmRETDFOTk8zNGlwdDJXTCtHd1F4akhubmx6djI5dy9oZXNB?=
 =?big5?B?Vk5EYXh3S2ErbEZyYTdPbjNiQjN3VUFWK3N2ZlZRUytNY0ppMUpybjN4N3I1WllN?=
 =?big5?B?UUsvdzZUT1lFeWdEcXpQUjNnSE5nblZjWXQ2QzgzK3FYVVBQZ1kvM3R0SC9BYmVu?=
 =?big5?B?cG5YUStGd1RFYzE5QWhDYmYyRVhRdTlSb3IrS3JPajYxcVR0azJ6cVRYUlpTVllH?=
 =?big5?B?ck9nZGJkWXR3SEtQemxhRjMreURIUHRQcktoZUdOQnRQZWFGcE1MSktkcGxsWnAy?=
 =?big5?B?S09GRFcxZ0src3BKUWF5TjhuWDMwOEVpOGR4RmtreTlTVlpRZTJWQW5qMmg1emtn?=
 =?big5?B?N1B4eUF4SVlaUVhiWmtKblZjcUNyc1JhT2h2ZklOajBRTHhrY0VrbHIrZHNqWHVm?=
 =?big5?B?TGsrSFkyNk93MW1FY2tZRWVFSGtMKytUTytGTlQ2TEZtQ1lqSEVqTkgvMFFxV054?=
 =?big5?B?WlNKa1FlUmMwQWMwYzMra1lNY3B2aTF6NTBGZXlOcDdiV2ozR3EzRlBOZWlEbzEx?=
 =?big5?B?MVhUTW9ncllsMHE1V2FyM3ArckxOQndCM0VHcEdIYlhlamdOL0h2cXo5OGlGNUh1?=
 =?big5?B?QVVRZ3ZGblFhYlZBQ3NTRHR3Z3RmYnNDU0NCRUdOUnRUTjVoMC9ZSE55WUh0bHhV?=
 =?big5?B?b3BsN1hSNEZHOWpxRmJtZ3lkQUdiL25yTk0zMFZtRUQ5ZWYxMDhKbXhDcjdVcG5u?=
 =?big5?B?ald3WHorMGU2TnlqbHFHWSsrU3BxeTVjL2NHdmhVMU44cFYzUkxJaXRJRkxHaGI3?=
 =?big5?B?ZFY3Vlc0WERnRFBGbUF6MGNnT21oMnU1MnFNUUh6UzIrVytqdXVkMjdIMTEyb3I1?=
 =?big5?B?S3RpYk9mc0tnZzBKT05Xc0ZEOVpIdnR1cmJUOTN1S3BZNHAzWFRidEMyRXFRdzYy?=
 =?big5?B?bitxR29UMHNvcTVwSGkyVVB2WWhKZWM2N0tBZmV6ZlNlLzZQcWhORkQ2SW90UEw0?=
 =?big5?B?dFU3TkpNQ0tTVWFaK0ZycWF0Z2J6ZlVsOTlEKzlyV01hVG9XVEJMRTBxNkgxSnlz?=
 =?big5?B?THE1Wm1JSjNRaWI2TG1QU25ZYWVWOUtMMzNaRVJ1bG5hZmRJNWpxTnBQQUpzdDk3?=
 =?big5?B?S0pwRUU2WDc1RE84bW12Yk5NNE1YZlJiQ3pqNmRCcWxNU0lacUlqT3ppQ2t0bDVr?=
 =?big5?B?SXArVW1hUlBLamVvMkw2eDFRemxjR3ZzNENXVzRmNkZJTEcxcTJjUHYyTHB4aGdL?=
 =?big5?B?R1M2aHhXTXovZ0NvbXhJeVBkaFNEUUdqZjhpekVUVVpIVnV2TXo1bys1N29IVnVX?=
 =?big5?B?UUlBNDJhbENTVnRIamFpTVF0WXg4OWQ2bnZEbjRlQm9IL3pOZlNqM1pUZVE2K0Rm?=
 =?big5?B?a05WVVhxUTBCU3FYN2tNZVdob1NFUFVpOFJEZTB5ekJRYVcvekNuMGRsaEFTamxn?=
 =?big5?B?YWI3STFaay9qTkUza2ZRVGUxaHU2ejh3OGY5N25KeGpPU3oydWVvNkZpQXBSbU84?=
 =?big5?B?ZjRLRnBBdXhxdktLMVY5QmVtR0N3WUJJT0lVUU1yUmpJcVFQQURlYkN5ZjAxZnZV?=
 =?big5?B?R0tPMUFYMVFVeTZ0Z0JVdmplQ0MvRTJSeHIydHliUnNteGFhMWdISjhWV2Z4UmE4?=
 =?big5?B?ZWE0OUhUblJoM3JJZFp4bDNYUlhiZz09?=
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: AAEON.COM.TW
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR02MB7239.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0d367f6-8841-4d1c-55d4-08df5455209d
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:27:50.5687
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 56a2d4be-9fe3-430e-b539-7e13a4744857
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YYlKicvryAbGujTaHHIwMAwuGUNgVnf4PdOXgyUEI9Jsi+T6f946RjbRpruwbEt0tuhdcewtObdjQSNDK+TZgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR02MB7091

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBCaWxseUNob3UgqVCz1a3bDQo+
IFNlbnQ6IFR1ZXNkYXksIFNlcHRlbWJlciAyMiwgMjAyNiAxMTozMCBQTQ0KPiBUbzogJ1Rob21h
cyBSaWNoYXJkJyA8dGhvbWFzLnJpY2hhcmRAYm9vdGxpbi5jb20+OyBBbmR5IFNoZXZjaGVua28N
Cj4gPGFuZHJpeS5zaGV2Y2hlbmtvQGludGVsLmNvbT4NCj4gQ2M6IEdhcnlXYW5nIDxpczAxMjRA
Z21haWwuY29tPjsgSnVuWWluZ0xhaSC/4KtUv28NCj4gPEp1bllpbmdMYWlAYWFlb24uY29tLnR3
PjsgbGludXgtZ3Bpb0B2Z2VyLmtlcm5lbC5vcmc7IEphc29uSHVhbmcgtsCkr6pODQo+IDxKYXNv
bkh1YW5nQGFhZW9uLmNvbS50dz4NCj4gU3ViamVjdDogUkU6IFVwIFNxdWFyZWQgUHJvIDcwMDAg
KFVQTi1BRExOMDEpIGJyb2tlbiBCSU9TPw0KPiANCj4gPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2Ut
LS0tLQ0KPiA+IEZyb206IFRob21hcyBSaWNoYXJkIDx0aG9tYXMucmljaGFyZEBib290bGluLmNv
bT4NCj4gPiBTZW50OiBNb25kYXksIFNlcHRlbWJlciAxNCwgMjAyNiA0OjAxIFBNDQo+ID4gVG86
IEFuZHkgU2hldmNoZW5rbyA8YW5kcml5LnNoZXZjaGVua29AaW50ZWwuY29tPjsgQmlsbHlDaG91
IKlQs9Wt2w0KPiA+IDxCaWxseUNob3VAYWFlb24uY29tLnR3Pg0KPiA+IENjOiBHYXJ5V2FuZyA8
aXMwMTI0QGdtYWlsLmNvbT47IEp1bllpbmdMYWkgv+CrVL9vDQo+ID4gPEp1bllpbmdMYWlAYWFl
b24uY29tLnR3PjsgbGludXgtZ3Bpb0B2Z2VyLmtlcm5lbC5vcmc7IEphc29uSHVhbmcgtsCkrw0K
PiA+IKpOIDxKYXNvbkh1YW5nQGFhZW9uLmNvbS50dz4NCj4gPiBTdWJqZWN0OiBSZTogVXAgU3F1
YXJlZCBQcm8gNzAwMCAoVVBOLUFETE4wMSkgYnJva2VuIEJJT1M/DQo+ID4NCj4gPiCzb6xPpX6z
obZspfOhR6ZipbS2fbNztbKpTar+pfOkp6tloUG90L1Uq0+5caRstmyl86xPpnel/qq6oUMgVGhp
cw0KPiA+IGlzIGFuIGV4dGVybmFsIGVtYWlsOiBwbGVhc2UgbWFrZSBzdXJlIHRoZSBlbWFpbCBp
cyBzZWN1cmUgYmVmb3JlDQo+ID4gb3BlbmluZyBsaW5rcyBhbmQgYXR0YWNobWVudHMuDQo+ID4N
Cj4gPiBPbiA5LzExLzI2IDg6MTggUE0sIEFuZHkgU2hldmNoZW5rbyB3cm90ZToNCj4gPiA+IE9u
IFRodSwgQXVnIDIwLCAyMDI2IGF0IDEwOjA0OjEzQU0gKzAwMDAsIEJpbGx5Q2hvdSCpULPVrdsg
d3JvdGU6DQo+ID4gPj4+IE9uIFRodSwgQXVnIDIwLCAyMDI2IGF0IDA5OjIzOjQzQU0gKzAzMDAs
IEFuZHkgU2hldmNoZW5rbyB3cm90ZToNCj4gPiA+Pj4+IE9uIFRodSwgQXVnIDIwLCAyMDI2IGF0
IDA1OjE5OjA2QU0gKzAwMDAsIEJpbGx5Q2hvdSCpULPVrdsgd3JvdGU6DQo+ID4gPj4+Pj4+IE9u
IE1vbiwgQXVnIDEwLCAyMDI2IGF0IDA0OjE3OjQzQU0gKzAwMDAsIEJpbGx5Q2hvdSCpULPVrdsN
Cj4gPiB3cm90ZToNCj4gPiA+Pj4+Pj4+IERlYXIgQW5keSwNCj4gPiA+Pj4+Pj4+DQo+ID4gPj4+
Pj4+PiBUaGFuayB5b3UgZm9yIHlvdXIgZmVlZGJhY2ssIGFuZCB3ZSBzaW5jZXJlbHkgYXBvbG9n
aXplIGZvcg0KPiA+ID4+Pj4+Pj4gdGhlDQo+ID4gZGVsYXkuDQo+ID4gPj4+Pj4+Pg0KPiA+ID4+
Pj4+Pj4gV2UgYXJlIGN1cnJlbnRseSB1cGRhdGluZyB0aGUgQklPUyB0byBjb25maWd1cmUgdGhl
IEhBVA0KPiA+ID4+Pj4+Pj4gY29ubmVjdG9yIHBpbnMgdG8gR1BJTy9HUE8gbW9kZSwgd2hpY2gg
d2lsbCBlbnN1cmUgaW50ZXJydXB0DQo+ID4gPj4+Pj4+PiBzdXBwb3J0DQo+ID4gPj4+IG9uIHRo
ZSBPUyBzaWRlLg0KPiA+ID4+Pj4+Pj4gV2Ugd2lsbCB1cGRhdGUgdGhlIEJJT1MgYXMgc29vbiBh
cyBwb3NzaWJsZSBhbmQgc2hhcmUgaXQgd2l0aA0KPiA+ID4+Pj4+Pj4geW91IGZvcg0KPiA+ID4+
PiB0ZXN0aW5nLg0KPiA+ID4+Pj4+Pj4NCj4gPiA+Pj4+Pj4+IFRoYW5rcyBhZ2FpbiBmb3IgeW91
ciBwYXRpZW5jZSBhbmQgc3VwcG9ydC4NCj4gPiA+Pj4+Pj4NCj4gPiA+Pj4+Pj4gVGhhbmtzIGZv
ciB0aGUgZ29vZCBuZXdzLCBJJ20gbG9va2luZyBmb3J3YXJkIHRvIHRlc3QgaXQhDQo+ID4gPj4+
Pj4+DQo+ID4gPj4+Pj4gVGhlIHVwZGF0ZWQgQklPUyBmb3IgdGhlIFVQTi1BRExOMDEgcHJvamVj
dCB3aXRoIHRoZSBIQVQNCj4gPiA+Pj4+PiBjb25uZWN0b3IgcGluDQo+ID4gPj4+IGNvbmZpZ3Vy
YXRpb25zIGlzIHJlYWR5LiBLaW5kbHkgZG93bmxvYWQgaXQgaGVyZSBmb3IgdGVzdGluZzoNCj4g
PiA+Pj4+Pg0KPiA+IGh0dHBzOi8vYWFlb24zNjUtbXkuc2hhcmVwb2ludC5jb20vcGVyc29uYWwv
bmFzX2FhZW9uX2NvbV90dy9fbGF5bw0KPiA+ID4+Pj4+DQo+ID4NCj4gdXQ/eHNkYXRhPU1EVjhN
REo4UW1sc2JIbERhRzkxUUdGaFpXOXVMbU52YlM1MGQzeGhORE15TkRWa04NCj4gPiAyTTJaRFUw
DQo+ID4gPj4+Pj4NCj4gPg0KPiBZMlUxWW1Zd1pqQTRaR1l4TWpNMk5qSXlZbncxTm1FeVpEUmla
VGxtWlRNME16QmxZalV6T1RkbE1UTmhODQo+ID4gRGMwTkQNCj4gPiA+Pj4+Pg0KPiA+DQo+IGcx
TjN3d2ZEQjhOak01TWpRNU5qazJPVFkzTURVMU5UZzRmRlZ1YTI1dmQyNThWRmRHY0dKSFduTmlN
DQo+ID4gMlE0WlhsSw0KPiA+ID4+Pj4+DQo+ID4NCj4gUm1KWVFqQmxWVEZvWTBkcmFVOXVVbmxr
VjFWelNXeFphVTlwU1hkTWFrRjFUVVJCZDAxRFNYTkpiRUZwVDJsDQo+ID4gS1dHDQo+ID4gPj4+
Pj4NCj4gPg0KPiBGWE5IcE5hVWx6U1d0R1QwbHFiMmxVVjBad1lrTkpjMGxzWkZWSmFtOTVabEU5
UFh3d2ZIeDgmc2RhdGE9ZWtaeg0KPiA+IGENCj4gPiA+Pj4+Pg0KPiBrbDZTM2xwZEVSNVEwaElS
SFY2VEVGWk5taHNlWFUwYzA5aFVVTkhjek0xYjFwRVNrRnhUVDAlM2QNCj4gPiA+Pj4+Pg0KPiA+
ID4+Pg0KPiA+DQo+IHMvMTUvb25lZHJpdmUuYXNweD9pZD0lMmZwZXJzb25hbCUyZm5hc19hYWVv
bl9jb21fdHclMmZEb2N1bWVudHMlMmYNCj4gPiAwDQo+ID4gPj4+Pj4NCj4gPiA+Pj4NCj4gPg0K
PiAwNyVFOCVCQiU5RiVFOSVBQiU5NCVFOSU5NiU4QiVFNyU5OSVCQyVFOCU5OSU5NSUyZkJJT1Ml
MmYNCj4gPiA+Pj4gX1JlbGVhc2VkX0INCj4gPiA+Pj4+Pg0KPiA+ID4+Pg0KPiA+DQo+IElPUyUy
ZlVQTi1BRExOMDElMmZVTkFTQU0zNi56aXAmcGFyZW50PSUyZnBlcnNvbmFsJTJmbmFzX2FhZW9u
X2NvDQo+ID4gPj4+IG1fdA0KPiA+ID4+Pj4+DQo+ID4gPj4+DQo+ID4NCj4gdyUyZkRvY3VtZW50
cyUyZjAwNyVFOCVCQiU5RiVFOSVBQiU5NCVFOSU5NiU4QiVFNyU5OSVCQyVFDQo+ID4gOA0KPiA+
ID4+PiAlOTklOTUlMmZCDQo+ID4gPj4+Pj4NCj4gPiA+Pj4NCj4gPg0KPiBJT1MlMmZfUmVsZWFz
ZWRfQklPUyUyZlVQTi1BRExOMDEmZ2E9MSZMT0Y9MSZ4c2RhdGE9TURWOE1ESjhRDQo+ID4gPj4+
IG1sc2JIbEQNCj4gPiA+Pj4+Pg0KPiA+ID4+Pg0KPiA+DQo+IGFHOTFRR0ZoWlc5dUxtTnZiUzUw
ZDN3NU1EVTFaVGhqTm1FNU5qUTBZakExWldReFlqQTRaR1ZtWlRnDQo+ID4geg0KPiA+ID4+PiBZ
akppWkh3MQ0KPiA+ID4+Pj4+DQo+ID4gPj4+DQo+ID4NCj4gTm1FeVpEUmlaVGxtWlRNME16QmxZ
alV6T1RkbE1UTmhORGMwTkRnMU4zd3dmREI4TmpNNU1qSTRNRE0NCj4gPiA+Pj4gNE9UazJOamsz
DQo+ID4gPj4+Pj4NCj4gPiA+Pj4NCj4gPiBNalk1ZkZWdWEyNXZkMjU4VkZkR2NHSkhXbk5pTTJR
NFpYbEtSbUpZUWpCbFZURm9ZMGRyYVU5dVVubGtWMQ0KPiA+IFZ6DQo+ID4gPj4+IFNXeFoNCj4g
PiA+Pj4+Pg0KPiA+ID4+Pg0KPiA+DQo+IGFVOXBTWGRNYWtGMVRVUkJkMDFEU1hOSmJFRnBUMmxL
V0dGWE5IcE5hVWx6U1d0R1QwbHFiMmxVVjBad1kNCj4gPiBrDQo+ID4gPj4+IE5KYzBscw0KPiA+
ID4+Pj4+DQo+ID4gPj4+DQo+ID4NCj4gWkZWSmFtOTVabEU5UFh3d2ZIeDgmc2RhdGE9VWxkSE1s
aEZOV3hYTTNodGFERkNNR2RLVjNwWlRUWjFNeg0KPiA+ID4+PiBaT01GQnpXDQo+ID4gPj4+Pj4g
R2RTTm10aE0yUnNObkZ6U1QwJTNkDQo+ID4gPj4+Pg0KPiA+ID4+Pj4gSG1tLi4uIEkgY2FuJ3Qg
bG9naW4gdGhlcmUgd2l0aCBteSBAaW50ZWwuY29tIGFjY291bnQuIEkgc3VwcG9zZQ0KPiA+ID4+
Pj4gdGhhdCBzaGFyZSBpcyBvbmx5IGZvciB5b3VyIGNvbXBhbnkuIE1heWJlIE1TIFRlYW1zIHdp
bGwgd29yayBiZXR0ZXI/DQo+ID4gPj4+DQo+ID4gPj4+IE9yIGp1c3Qgc2VudCBhbiBhcmNoaXZl
IHByaXZhdGVseSB0byBteSBAaW50ZWwuY29tIGFkZHJlc3M/DQo+ID4gPj4+DQo+ID4gPj4gU29y
cnkgYWJvdXQgdGhhdCEgSaGmdmUgdXBkYXRlZCB0aGUgZG93bmxvYWQgbGluayBhbmQgZml4ZWQg
dGhlDQo+ID4gcGVybWlzc2lvbnMuIENvdWxkIHlvdSBwbGVhc2UgZ2l2ZSBpdCBhbm90aGVyIHRy
eT8gVGhhbmtzIQ0KPiA+ID4+IGh0dHBzOi8vYWFlb24zNjUtbXkuc2hhcmVwb2ludC5jb20vOnU6
L2cvcGVyc29uYWwvYmlsbHljaG91X2FhZW9uX2MNCj4gPiA+PiBvbQ0KPiA+ID4+DQo+ID4gX3R3
L0lRQWRzVGRXVVFodlFwQW9TOGxFTFRlOEFaSzcwT1JsNkZCLU5kY2YwbFhVd3VzP2U9WlYwTXZT
JnhzDQo+ID4gZGF0YT1NDQo+ID4gPj4NCj4gPg0KPiBEVjhNREo4UW1sc2JIbERhRzkxUUdGaFpX
OXVMbU52YlM1MGQzeGhORE15TkRWa04yTTJaRFUwWTINCj4gPiBVMVltWXdaakE0WkcNCj4gPiA+
Pg0KPiA+DQo+IFl4TWpNMk5qSXlZbncxTm1FeVpEUmlaVGxtWlRNME16QmxZalV6T1RkbE1UTmhO
RGMwTkRnMU4zd3dmRA0KPiA+IEI4TmpNNU1qUQ0KPiA+ID4+DQo+ID4NCj4gNU5qazJPVFkzTURj
eU1qZzFmRlZ1YTI1dmQyNThWRmRHY0dKSFduTmlNMlE0WlhsS1JtSllRakJsVlRGb1kNCj4gPiAw
ZHJhVTl1DQo+ID4gPj4NCj4gPg0KPiBVbmxrVjFWelNXeFphVTlwU1hkTWFrRjFUVVJCZDAxRFNY
TkpiRUZwVDJsS1dHRlhOSHBOYVVselNXdEdUDQo+ID4gMGxxYjJsVVYNCj4gPiA+Pg0KPiA+DQo+
IDBad1lrTkpjMGxzWkZWSmFtOTVabEU5UFh3d2ZIeDgmc2RhdGE9U2s1b1JUVXJORUl5YWtwTGJq
WndURTFsYkVkcg0KPiA+IGJXcA0KPiA+ID4+IHdSWFJYYkdscWJURTRlamRRZEV4T2FrRk5RVDAl
M2QNCj4gPiA+DQo+ID4gPiBUaGFuayB5b3UhDQo+ID4gPg0KPiA+ID4gU29ycnkgZm9yIHRoZSBk
ZWxheWVkIHJlcGx5IChmb3IgdGhlIHJlY29yZCBJIGhhdmUgdXBkYXRlZCBCSU9TIG1vcmUNCj4g
PiA+IHRoYW4gdHdvIHdlZWtzIGFnbywgYnV0IGhhdmVuJ3QgaGFkIHRpbWUgYWN0dWFsbHkgcGVy
Zm9ybSBhbnkgdGVzdHMpLg0KPiA+ID4gVG9kYXkgSSB0cmllZCB0byB1c2Ugc28gY2FsbGVkIEdQ
SU8gMTEgYW5kIEdQSU8gMTIgKG9uIDQwLXBpbiBIQVQNCj4gPiA+IGNvbm5lY3RvcikgYXMgaW5w
dXQgZm9yIHRoZSBldmVudCBnZW5lcmF0aW9uLiBJdCB3b3JrcyBuaWNlbHkuIEFsc28NCj4gPiA+
IEkgaGF2ZSBicmllZmx5IGxvb2tlZCBhdCB0aGUgJ3BpbnMnIGZpbGUgZm9yIHRoZSBwaW5zIDIw
NSBhbmQgMjA4DQo+ID4gPiAoSXMgdGhhdCBjb3JyZWN0IG1hcHBpbmc/IEkgdG9vayBpdCBmcm9t
IHRoZSBfQ1JTIG9mIHRoZSByZXNwZWN0aXZlDQo+ID4gPiBEZXZpY2Ugb2JqZWN0DQo+ID4gaW4g
RFNEVCksIGFuZCBhbHNvIGNoZWNrZWQgdGhlIHdob2xlIGxpc3QgYXQgYSBnbGFuY2UuDQo+ID4g
PiBBbGwgc2VlbXMgbXVjaCBiZXR0ZXIgbm93IKFYIG5vIFtBQ1BJXSwgbm8gW0xPQ0tFRCAqXSBm
bGFncyB3ZXJlIHNldCwNCj4gPiA+IHdoaWNoIGlzIHRoZSBnb2FsLiBUTDtEUjogSSBjYW4gY29u
ZmlybSBpdCB3b3JrcyBmb3IgbWUhIFdvdWxkIHRoaXMNCj4gPiA+IGJlIGFuIG9mZmljaWFsIG9u
ZSBvciBzaG91bGQgSSB3YWl0IGZvciB0aGUgb2ZmaWNpYWwgcmVsZWFzZSBhbmQgcmUtdGVzdD8N
Cj4gPiA+DQo+ID4gSSBoYXZlIGEgVXAgU3F1YXJlZCBQcm8gNzAwMCwgc28gSSdtIGFsc28gaW50
ZXJlc3RlZCBieSB0aGlzIGZpeC4NCj4gPiBQbGVhc2UgbGV0IG1lIGtub3cgb25jZSB0aGUgb2Zm
aWNpYWwgcmVsZWFzZSBpcyBhdmFpbGFibGUuDQo+ID4NCj4gPiBCZXN0IFJlZ2FyZHMsDQo+ID4g
VGhvbWFzDQo+IEhpIEFuZHksIFRob21hcywNCj4gQW5keSwNCj4gVGhhbmtzIGZvciB0aGUgdXBk
YXRlIGFuZCBmb3IgcmUtdGVzdGluZy4NCj4gVGhlIEJJT1MgeW91IHRlc3RlZCBpcyBhIHByZS1y
ZWxlYXNlL2VuZ2luZWVyaW5nIHZlcnNpb24uDQo+IFdlIHdpbGwgcHJvdmlkZSB0aGUgb2ZmaWNp
YWwgQklPUyByZWxlYXNlIGFzIHNvb24gYXMgcG9zc2libGUuDQo+IFRob21hcywNCj4gVGhhbmtz
IGZvciB5b3VyIGludGVyZXN0LiBUaGUgc2FtZSBCSU9TIGZpeCB3aWxsIGFsc28gYmUgYXBwbGll
ZCB0byB0aGUgVVANCj4gU3F1YXJlZCBQcm8gNzAwMC4NCj4gV2Ugd2lsbCBwcm92aWRlIHRoZSBv
ZmZpY2lhbCBCSU9TIHJlbGVhc2UgYXMgc29vbiBhcyBwb3NzaWJsZS4NCj4gVGhhbmtzIGFnYWlu
IGZvciB0aGUgdGVzdGluZyBhbmQgY29uZmlybWF0aW9uLg0KSGkgQW5keSBhbmQgVGhvbWFzLA0K
VGhlIG9mZmljaWFsIEJJT1MgcmVsZWFzZSBmb3IgVVAgU1FVQVJFRCBQUk8gNzAwMCBpcyBub3cg
YXZhaWxhYmxlLg0KUGxlYXNlIG5vdGUgdGhhdCB0aGlzIEJJT1Mgc3VwcG9ydHMgYm90aCBJbnRl
bCBBbGRlciBMYWtlLU4gKEFETC1OKSBhbmQgVHdpbiBMYWtlIChUV0wpIHBsYXRmb3Jtcy4NCkJJ
T1MgVmVyc2lvbjogVU5UV0FNMTUNCkRvd25sb2FkOg0KaHR0cHM6Ly9uZXdkYXRhLmFhZW9uLmNv
bS50dy9ET1dOTE9BRC9CSU9TL1VQTi1UV0wwMShVUCUyMFNxdWFyZWQlMjBQcm8lMjBUV0wpL1VO
VFdBTTE1LnppcA0KUGxlYXNlIGdpdmUgaXQgYSB0cnkgYW5kIGxldCB1cyBrbm93IGlmIHlvdSBl
bmNvdW50ZXIgYW55IGlzc3Vlcy4NClRoYW5rcyBhZ2FpbiBmb3IgeW91ciBwYXRpZW5jZSBhbmQg
c3VwcG9ydC4NCg0KQmVzdCByZWdhcmRzLCAgDQpCaWxseQ0K
