Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783919;
	b=eGJj4a/8aDcpiMBXG5pzByiooYKEOEaDO4Y6NwTAlFCNy2kafQWzYwvsXrPfFb1FXiM6
	 LTj2PYeMUu4OcW88swsh1m1UB786fdl7iJJIcCWEO8gWJwrsExKlc9vfN52uJ3ZlM8heS
	 umL89MF7pKtzjJJ1DRrtwYiKqLO08ymu4mrKaTpwKIOuxhtGnPP1PkHz7oTMOWaj7KmNx
	 cn/dysC+1xzy2ncWyqeGKAJRO2mlVCleAHHHoZHmwwycW7KQ+VX3P2vLhYqej/LQylkVg
	 aaSBKM/QIjjt5y+LUSxJ0TN5ThfZ3hmYvGPcZK+CQ+kgHplnuF/sRQEHrNy/pL55seQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783919;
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
	bh=lLTobQZS9uy7rQCRo3W6b2HUPqbljhevxCnFY6Np9oM=;
	b=BPzeO0f+CQIT/yMSAElP8bdujTAGG7kSQyebhi94P1B0hFw2TKEPrzjgI4bJWIQLDP7y
	 eipmPi6gX8kpZgDaoKbLdkNqgv/LCHg/Clg/AsxgGG6/LocuIbuqjiACmuXAJ+yJfE8kp
	 8c+qqfA9/tpqH9g4SVJO/kMhSXUAJF4qMsybCTcyZigdDWwNO3Y6tKsGhw7GcKjCfOJp/
	 dzKajZH9eiDKVtIOuq9RGcKBUgsMVtevuZ8ZHhDYPjQmorq4l+nX/TN3d1CgcdUVYpJss
	 BBR/BOUP+mkADlEkx5R8RX0rEQfe2Ev/vR8cpQUyWRNL4fa1q1JMKuh7FbkfUmKpdtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aaeon.com.tw;
	spf=pass smtp.mailfrom=aaeon.com.tw;
	dkim=pass header.d=AAEON.COM.TW header.i=@AAEON.COM.TW header.a=rsa-sha256 header.s=selector1 header.b=Kxv5zY0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.35
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013035.outbound.protection.outlook.com [40.107.44.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD298606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 02:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD298606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aaeon.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aaeon.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=AAEON.COM.TW header.i=@AAEON.COM.TW header.a=rsa-sha256 header.s=selector1 header.b=Kxv5zY0I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ExqYwFHwf+hON6/FmC8ADvBBzj4Tq325FohyyTpLkPKteIp/yHmHX21e5HRo1hwXi7oD5tYHsWFCoXlxs2GAT2A0VNyrm9vV5Ajy3vsheT0bezyAT5daFPDpXuLJbdzFNikA+Tg4MB5uLNmvVZHoTIAglpsDhTYMi8YavPxj6fyJNAqzXK1vz2xs0GxHwqvku7EjtrKyi0WYIlxjNbtS5c80HMABkryr7DRpdlwLiesLZQhEAe2SXd4hwrl7oVzQqI2yEvlFozXK3iyrITvhKxYKJavx0z4qdwsjiS8nl08ym4HE1Zp3sA4+pRJequcH+EyL1DQ+Ott0mra8YXZ1cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lLTobQZS9uy7rQCRo3W6b2HUPqbljhevxCnFY6Np9oM=;
 b=lA7x8OD7q2SRoejGlDVx1L6rQivqtpZtgn0+ZQ2gU6CREg29lcMSoxUJGsspeLltLgOXpNfIJGI85eI8FQiRr5aLA7lLmo8PhCSf2elKgjHPOzb2WV5DVeb9md6l4yW2hrNJOKlWGGFBb2R7vRLqA1o4ucKbThSQqnrPdabe2P0BaeVa7wOelfSMxdaqltwMiriOwpCwpu17MgI1rhMMAcabUhe9OBZ2zl70TGz5Nt24l3cY8WASZz61Gr1PLFl/JR8Yuv4AtZxJSqd9P8tsuT0VY7DUkaa3LNuUwPHKxCMS6rlbeR2MG+K6W/AhpU6LTPsz1v3HzFulKWUYnLwG8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aaeon.com.tw; dmarc=pass action=none header.from=aaeon.com.tw;
 dkim=pass header.d=aaeon.com.tw; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=AAEON.COM.TW;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lLTobQZS9uy7rQCRo3W6b2HUPqbljhevxCnFY6Np9oM=;
 b=Kxv5zY0IuBexofVFeLs2O9oDgj4IgQbCgLEl2lAp0WQgqtjVtjZMEXFkM7Fa3H5Y8tOzC+CHQOSHkm6qD8shuAbBoZH9Pu8uzEvWnDoUI0OVDf1ktTcCg2AhbJw2l2pik5g2UBq9W9JN1mfphgcUalif87Ilbj0FX9/r7uYrvjE=
Received: from KL1PR02MB7239.apcprd02.prod.outlook.com (2603:1096:820:127::10)
 by TYNPR02MB9704.apcprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 02:38:31 +0000
Received: from KL1PR02MB7239.apcprd02.prod.outlook.com
 ([fe80::2d6:2245:ecbc:ca26]) by KL1PR02MB7239.apcprd02.prod.outlook.com
 ([fe80::2d6:2245:ecbc:ca26%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 02:38:31 +0000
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
 AQHdEEdyeHj2H5neCk2cagLOPz7GorZmd4OAgBRGIkCAHBwdcIAAN80AgA+PiZCAABc5gIAAADeAgAA8XZCAIx5uAIAECpOAgA0NXqCAdyoF8IAAhn+AgADc+QCAATLLYA==
Date: Wed, 9 Dec 2026 02:38:31 +0000
Message-ID:
 <KL1PR02MB72392FA77821AC87D0F155C69F552@KL1PR02MB7239.apcprd02.prod.outlook.com>
References:
 <KL1PR02MB723976B817F54AEB9785B51D9FDE2@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <anl8TtJweGgob1kp@ashevche-desk.local>
 <KL1PR02MB7239DF2E12270CC4B58F55429FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aoadazG84iGSWCuI@ashevche-desk.local> <aoadmbnFae8C4y3q@ashevche-desk.local>
 <KL1PR02MB7239A0882DE535296B4ED5249FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aqRF9CrO42-_nwMO@ashevche-desk.local>
 <034a8506-f158-4fe1-af61-ff821744a63c@bootlin.com>
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <axcDx5s-EBzDcTNm@ashevche-desk.local>
 <bd0e922f-da59-41fd-ba9d-0d6901e6ed7c@bootlin.com>
In-Reply-To: <bd0e922f-da59-41fd-ba9d-0d6901e6ed7c@bootlin.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aaeon.com.tw;
x-ms-traffictypediagnostic: KL1PR02MB7239:EE_|TYNPR02MB9704:EE_
x-ms-publictraffictype: Email
client-request-id: b8296a5f-5255-440a-8ec0-186b1b5c3bab
request-id: f9e1ce16-64f0-4e5f-7bd5-08df559d836c
x-ms-office365-filtering-correlation-id: f9e1ce16-64f0-4e5f-7bd5-08df559d836c
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|4133799003|55112099003|261022105027099003|10067099003|261022113327099003|261021123027099003|261022115727099003|261026121527099003|261021121427099003|261026140227099003|261021133027099003|261028144727099003|261026135527099003|261026130827099003|261022075727099003|261021130227099003|261021135927099003|261102123227099003|261009223027099003|261009221227099003|38070700021;
x-microsoft-antispam-message-info:
 sRtduMh9TMFeEuXVc8j19NAulEEK+hxbfY7VBiy7ye3pH4RkahKz7gg/FoXNmrmSdPB80EoO62v2NTadnW0dj198rzHQwFoNfDkKjLpCu4I/vKhZgp66AldCsyh8ot4YKNQ2FiKAwBvdXT0xlh8nvKDEM8C1h2V/0T0zFL7quRBVWl2Y238kb+icafqnfaZ8mhXZ5SHnTk2Q0xFRA9/V1fcmZfiKrymTv7H4tVjMXVEgyo14xJLGCwZeC+WQiIEeBfVgqDz7h788abkmGNxnt0zOed9egPmOMWpuBRbkG4E+Nfq1ykma7U3sTJQMakaPClBJiFQc/vCjRssw/R8M5A7c341122AuGXD1Bt0mE9RHV90mpRSzvruoQjefQ7E3NU06z8lvbhGIXczDovymij3lBxdWt+/WDkQHcLkuwpvwRg3C7B/PAzN6n2bqllKPHWRwt7+11EOdjLbyW3EwNXOFD32iSdsyjowGL64jBUJm1k4QRIHeswMN0gZ9HHsZbjR7Haf72dFqoMcL1gi0ysqNUQUAw8/RxeE72vdlFJdWMf5CFkJDvJ08MuUmz2Rj1DbqplFtcI6hNmHp4tVHsuVCfd4uATV/bmfgMVtum70zFR9YrJ2lcGVrpe9dVVVY3/zsu/dM41n8p+M80mh2IQQABUMzElexv0NHK5HftIbyt0HEJmF3CBq4+KBT7CuHGGR9m+sKzhOmQEoUtkbeAqC9JpqgwCP0Mptt6nKb6Z8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(4133799003)(55112099003)(261022105027099003)(10067099003)(261022113327099003)(261021123027099003)(261022115727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021133027099003)(261028144727099003)(261026135527099003)(261026130827099003)(261022075727099003)(261021130227099003)(261021135927099003)(261102123227099003)(261009223027099003)(261009221227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?d2c5SFFCWVVpRHdvbUY2TzRpNllrSndTMEd0UExwd2FaNThrMlhESVBzZnFTbURX?=
 =?big5?B?NHZkY1d4a0JVT2RONEZDak9YVVNyVGVuYmR5S0NIT3NyaU8yZ05vUERUdnptVCtM?=
 =?big5?B?QStuS3ZpR1JVM0ZaY0xFZVF3aDdLUlZRRWU3SElNR3IxajdNcko5WHBRdFdFUWhl?=
 =?big5?B?eHVwSGRIZUE2WkhmaHNURXZjV3EvMTlHcTV2MTBiRFA2Q2lEVHVJdzdZS29MNEI1?=
 =?big5?B?V0M0Q2xuUEt6Vmx5TFZOemlUcGVYemtzejBpeXJBMVg2Szl1dEUrWitsNzJiRk9I?=
 =?big5?B?ejdkYkFRQVg5WXBDY2txOUI5ZjFaTk1ybFJGK1ZPQnBwSitZbWdXdW5sTXFOVnl2?=
 =?big5?B?SmdVVjl2c0h1OWFmNXp0RmJkQTFsS0V1MkdOWk5DT2FaV3dacnkzc2dCWmJmVllJ?=
 =?big5?B?dS95cTJvL1ZzakNaTGZoUGZWdkRweEFiMjdaUGVwc2JKNDhtdDkrckp0cTR3YWpM?=
 =?big5?B?U2EwckVFeDRTTDRMZHF1U0Q5MGVNeVRRaHVWRUpXVjZsejhsQmFLVGYvcUJWQ05X?=
 =?big5?B?MHVSNU03TU1Ocnk1VHFqMHVma0cza2ZWY2x4TVo0d3hZVnZxeTlQSHJJNzYwdW9x?=
 =?big5?B?SnZLb2FuRlNMOWM2YkxOUnAxbjZOWXdRRzlTa0l2U1NDdUVqUUl6TEFaYlpmZmlC?=
 =?big5?B?bFFMSEI2NGIyMmdEQ2d4anhLYWh5ZGRkaWYrMVNIMXR0SThtb1FIUjhlNGVLODUr?=
 =?big5?B?Z2hsQmV6cmVGSWJ3dUFhUVhkZHVueU9NZWNmVUtNcWRJWmM2NnRDNkFZT3lKM1Zw?=
 =?big5?B?RDNXMnk4aUhYZ2lRdDdmWGhFTXJ4QVhHU29xSFo0OUd0MEZ1RmFuUFRlM3crSHZY?=
 =?big5?B?cHZ3c0p4Y09uMlFuM1l5R1d4Tzd3aWFqVDZ1TncvcGU0V3F1VnVJS0VMM1VSY3NM?=
 =?big5?B?NjgySjVvZzJsUENwSGNvMUFpS0dHbGRwQ2oyWFZHdzJrekpDQjNLR3NEUmsvWDd6?=
 =?big5?B?a05jV2VGSDc3WW8zUHNrTUx6TlFjS0hqa0MzSUxkRUs1YUt1dmwweGFGVWMyQVZW?=
 =?big5?B?WG8xWk5DL2lxNS9qUnV3VnVYaWpMSGp1RjhPZWJpR05ITnN3ZDdPVEFiTytQQS9V?=
 =?big5?B?M0NYdkJ3ckdseFJKTXBmWVNsMStLR05EMDhjMGI1OXVUeVh0M3hsMnlicUJwSUZK?=
 =?big5?B?YjN4M2pBclNwM2hVREk5c0lJZzFzbU94KzR1RXR3RStrTzA2K0VkT2hRVHBaU3VU?=
 =?big5?B?WHgrMVRmczlDcHJycW1sSE1xTHFjQS9ZZ0ZwczR3dEp6MUNNME5rdUQwMGsrT3VB?=
 =?big5?B?U013OStSOUZLN3FEVm5sdnYrMjd5b0JMM3pMczZ2Rk1YeHNRMG4vOFc4azN1WGhm?=
 =?big5?B?Vzhvb2p5c0paQnIxVER4MkN4Nmtkek5JN1BJSklrR0gwcnRJNlZXenJHRmt3V2JG?=
 =?big5?B?Z0t2TGl4bnIwVzUvaWU0ZWVRZ3lDeTFtS0Y1djZGNTNaTnZiWXlLdjBQbzVldyto?=
 =?big5?B?VE5PWTRYWlQrc281VDZrOWxnb0lxOWlVWC9tYWpSbUtNL20ySzhuT25FT04zekJu?=
 =?big5?B?V2dBWVN3czFFc2tCMVA4YzBnVm5STGR6UHZJMWo2bVpMSlI1YlBVYWtGVis5azFk?=
 =?big5?B?U1dCTm9NQkRSM1YyY3I0YlZUNTZOZHJ6cGxXa2djclJ4RFg4TnJuK3BoUnlXK3ov?=
 =?big5?B?S2FhcFkySGw0bjlnTUJjeU9SbVhtTTQ2dWVweHB3ZnRlUll5dG5wd3hMeU54YnE5?=
 =?big5?B?Q2Zwd0dBNW5qditXck0zdlhRVHlRY1lCQlh5akF4d2NKUlMxcm44WmhrZ1EvWkV0?=
 =?big5?B?RGdjcEdTOXBpNmh4cHF3a0RDNnN2VW5DaDdNSVoxd3U4Z3RnS0VhVmg4Q2Z0L2k0?=
 =?big5?B?L2RueDhpRXp6RktiMndpWEV3RGJVQ3pRcHRRUTZTM1Bya2RtelRBUWVEek1NVXdX?=
 =?big5?B?RWZhUjhLWHQxMm5FY2VxdnFjaHpZUGM3Q2Vrbm1XWkZxbjFXckg0NU9QMVkzOVFK?=
 =?big5?B?SlRSaVRqZU1NcVE0eFJGUGFrK0NnWkVFeEhnRTc0UUxUN1VLcWRzYmRudVdxVFhU?=
 =?big5?B?YkJOYXZrNHVMWlJVbkY1Y0pYUTBIMkpMTWNlUXdjdVZzcDkyZ211aml0cCtyQ2h3?=
 =?big5?B?UU4zeTRHa3RKZUlkbzlrZEk0NDZ1UTV4MXBOODh2SVkzZkxvZXlNTU5TNFZiMDRr?=
 =?big5?B?Q2FKcWdOM2xCRlZPRWtGQ1ZrT29mbC9Ed2VFSlNYR0tUbk9CV3F3aEtxWUFWNmxZ?=
 =?big5?B?RE4yRW5rajd5Wk5ncVZLOXFHYk9Tdz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f9e1ce16-64f0-4e5f-7bd5-08df559d836c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:38:31.2305
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 56a2d4be-9fe3-430e-b539-7e13a4744857
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pVFs1RJ0J0YIlMy9PEnwj3eL9OcEceKRy/5ZsLYwe4cSHgTPMjvtKOQzi0B0qNRYhr9i+GZcopY4VLx2uNH7hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR02MB9704

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBUaG9tYXMgUmljaGFyZCA8dGhv
bWFzLnJpY2hhcmRAYm9vdGxpbi5jb20+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIw
MjYgNDoxOCBQTQ0KPiBUbzogQW5keSBTaGV2Y2hlbmtvIDxhbmRyaXkuc2hldmNoZW5rb0BpbnRl
bC5jb20+OyBCaWxseUNob3UgqVCz1a3bDQo+IDxCaWxseUNob3VAYWFlb24uY29tLnR3Pg0KPiBD
YzogR2FyeVdhbmcgPGlzMDEyNEBnbWFpbC5jb20+OyBKdW5ZaW5nTGFpIL/gq1S/bw0KPiA8SnVu
WWluZ0xhaUBhYWVvbi5jb20udHc+OyBsaW51eC1ncGlvQHZnZXIua2VybmVsLm9yZzsgSmFzb25I
dWFuZyC2wKSvqk4NCj4gPEphc29uSHVhbmdAYWFlb24uY29tLnR3Pg0KPiBTdWJqZWN0OiBSZTog
VXAgU3F1YXJlZCBQcm8gNzAwMCAoVVBOLUFETE4wMSkgYnJva2VuIEJJT1M/DQo+IA0KPiCzb6xP
pX6zobZspfOhR6ZipbS2fbNztbKpTar+pfOkp6tloUG90L1Uq0+5caRstmyl86xPpnel/qq6oUMg
VGhpcw0KPiBpcyBhbiBleHRlcm5hbCBlbWFpbDogcGxlYXNlIG1ha2Ugc3VyZSB0aGUgZW1haWwg
aXMgc2VjdXJlIGJlZm9yZSBvcGVuaW5nIGxpbmtzDQo+IGFuZCBhdHRhY2htZW50cy4NCj4gDQo+
IE9uIDEyLzcvMjYgODowNyBQTSwgQW5keSBTaGV2Y2hlbmtvIHdyb3RlOg0KPiA+IE9uIE1vbiwg
RGVjIDA3LCAyMDI2IGF0IDExOjI3OjUwQU0gKzAwMDAsIEJpbGx5Q2hvdSCpULPVrdsgd3JvdGU6
DQo+ID4+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiA+Pj4gRnJvbTogQmlsbHlDaG91
IKlQs9Wt2w0KPiA+Pj4gU2VudDogVHVlc2RheSwgU2VwdGVtYmVyIDIyLCAyMDI2IDExOjMwIFBN
DQo+ID4+Pj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPj4+PiBGcm9tOiBUaG9tYXMg
UmljaGFyZCA8dGhvbWFzLnJpY2hhcmRAYm9vdGxpbi5jb20+DQo+ID4+Pj4gU2VudDogTW9uZGF5
LCBTZXB0ZW1iZXIgMTQsIDIwMjYgNDowMSBQTSBPbiA5LzExLzI2IDg6MTggUE0sIEFuZHkNCj4g
Pj4+PiBTaGV2Y2hlbmtvIHdyb3RlOg0KPiA+Pj4+PiBPbiBUaHUsIEF1ZyAyMCwgMjAyNiBhdCAx
MDowNDoxM0FNICswMDAwLCBCaWxseUNob3UgqVCz1a3bIHdyb3RlOg0KPiA+Pj4+Pj4+IE9uIFRo
dSwgQXVnIDIwLCAyMDI2IGF0IDA5OjIzOjQzQU0gKzAzMDAsIEFuZHkgU2hldmNoZW5rbyB3cm90
ZToNCj4gPj4+Pj4+Pj4gT24gVGh1LCBBdWcgMjAsIDIwMjYgYXQgMDU6MTk6MDZBTSArMDAwMCwg
QmlsbHlDaG91IKlQs9Wt2w0KPiB3cm90ZToNCj4gPj4+Pj4+Pj4+PiBPbiBNb24sIEF1ZyAxMCwg
MjAyNiBhdCAwNDoxNzo0M0FNICswMDAwLCBCaWxseUNob3UgqVCz1a3bDQo+ID4+Pj4gd3JvdGU6
DQo+ID4+Pj4+Pj4+Pj4+DQo+ID4+Pj4+Pj4+Pj4+IFRoYW5rIHlvdSBmb3IgeW91ciBmZWVkYmFj
aywgYW5kIHdlIHNpbmNlcmVseSBhcG9sb2dpemUgZm9yDQo+ID4+Pj4+Pj4+Pj4+IHRoZQ0KPiA+
Pj4+IGRlbGF5Lg0KPiA+Pj4+Pj4+Pj4+Pg0KPiA+Pj4+Pj4+Pj4+PiBXZSBhcmUgY3VycmVudGx5
IHVwZGF0aW5nIHRoZSBCSU9TIHRvIGNvbmZpZ3VyZSB0aGUgSEFUDQo+ID4+Pj4+Pj4+Pj4+IGNv
bm5lY3RvciBwaW5zIHRvIEdQSU8vR1BPIG1vZGUsIHdoaWNoIHdpbGwgZW5zdXJlIGludGVycnVw
dA0KPiA+Pj4+Pj4+Pj4+PiBzdXBwb3J0DQo+ID4+Pj4+Pj4gb24gdGhlIE9TIHNpZGUuDQo+ID4+
Pj4+Pj4+Pj4+IFdlIHdpbGwgdXBkYXRlIHRoZSBCSU9TIGFzIHNvb24gYXMgcG9zc2libGUgYW5k
IHNoYXJlIGl0DQo+ID4+Pj4+Pj4+Pj4+IHdpdGggeW91IGZvcg0KPiA+Pj4+Pj4+IHRlc3Rpbmcu
DQo+ID4+Pj4+Pj4+Pj4+DQo+ID4+Pj4+Pj4+Pj4+IFRoYW5rcyBhZ2FpbiBmb3IgeW91ciBwYXRp
ZW5jZSBhbmQgc3VwcG9ydC4NCj4gPj4+Pj4+Pj4+Pg0KPiA+Pj4+Pj4+Pj4+IFRoYW5rcyBmb3Ig
dGhlIGdvb2QgbmV3cywgSSdtIGxvb2tpbmcgZm9yd2FyZCB0byB0ZXN0IGl0IQ0KPiA+Pj4+Pj4+
Pj4+DQo+ID4+Pj4+Pj4+PiBUaGUgdXBkYXRlZCBCSU9TIGZvciB0aGUgVVBOLUFETE4wMSBwcm9q
ZWN0IHdpdGggdGhlIEhBVA0KPiA+Pj4+Pj4+Pj4gY29ubmVjdG9yIHBpbg0KPiA+Pj4+Pj4+IGNv
bmZpZ3VyYXRpb25zIGlzIHJlYWR5LiBLaW5kbHkgZG93bmxvYWQgaXQgaGVyZSBmb3IgdGVzdGlu
ZzoNCj4gPj4+Pg0KPiA+Pj4+Pj4+PiBIbW0uLi4gSSBjYW4ndCBsb2dpbiB0aGVyZSB3aXRoIG15
IEBpbnRlbC5jb20gYWNjb3VudC4gSQ0KPiA+Pj4+Pj4+PiBzdXBwb3NlIHRoYXQgc2hhcmUgaXMg
b25seSBmb3IgeW91ciBjb21wYW55LiBNYXliZSBNUyBUZWFtcyB3aWxsDQo+IHdvcmsgYmV0dGVy
Pw0KPiA+Pj4+Pj4+DQo+ID4+Pj4+Pj4gT3IganVzdCBzZW50IGFuIGFyY2hpdmUgcHJpdmF0ZWx5
IHRvIG15IEBpbnRlbC5jb20gYWRkcmVzcz8NCj4gPj4+Pj4+Pg0KPiA+Pj4+Pj4gU29ycnkgYWJv
dXQgdGhhdCEgSaGmdmUgdXBkYXRlZCB0aGUgZG93bmxvYWQgbGluayBhbmQgZml4ZWQgdGhlDQo+
ID4+Pj4gcGVybWlzc2lvbnMuIENvdWxkIHlvdSBwbGVhc2UgZ2l2ZSBpdCBhbm90aGVyIHRyeT8g
VGhhbmtzIQ0KPiA+DQo+ID4+Pj4+IFRoYW5rIHlvdSENCj4gPj4+Pj4NCj4gPj4+Pj4gU29ycnkg
Zm9yIHRoZSBkZWxheWVkIHJlcGx5IChmb3IgdGhlIHJlY29yZCBJIGhhdmUgdXBkYXRlZCBCSU9T
DQo+ID4+Pj4+IG1vcmUgdGhhbiB0d28gd2Vla3MgYWdvLCBidXQgaGF2ZW4ndCBoYWQgdGltZSBh
Y3R1YWxseSBwZXJmb3JtIGFueQ0KPiB0ZXN0cykuDQo+ID4+Pj4+IFRvZGF5IEkgdHJpZWQgdG8g
dXNlIHNvIGNhbGxlZCBHUElPIDExIGFuZCBHUElPIDEyIChvbiA0MC1waW4gSEFUDQo+ID4+Pj4+
IGNvbm5lY3RvcikgYXMgaW5wdXQgZm9yIHRoZSBldmVudCBnZW5lcmF0aW9uLiBJdCB3b3JrcyBu
aWNlbHkuDQo+ID4+Pj4+IEFsc28gSSBoYXZlIGJyaWVmbHkgbG9va2VkIGF0IHRoZSAncGlucycg
ZmlsZSBmb3IgdGhlIHBpbnMgMjA1IGFuZA0KPiA+Pj4+PiAyMDggKElzIHRoYXQgY29ycmVjdCBt
YXBwaW5nPyBJIHRvb2sgaXQgZnJvbSB0aGUgX0NSUyBvZiB0aGUNCj4gPj4+Pj4gcmVzcGVjdGl2
ZSBEZXZpY2Ugb2JqZWN0DQo+ID4+Pj4gaW4gRFNEVCksIGFuZCBhbHNvIGNoZWNrZWQgdGhlIHdo
b2xlIGxpc3QgYXQgYSBnbGFuY2UuDQo+ID4+Pj4+IEFsbCBzZWVtcyBtdWNoIGJldHRlciBub3cg
oVggbm8gW0FDUEldLCBubyBbTE9DS0VEICpdIGZsYWdzIHdlcmUNCj4gPj4+Pj4gc2V0LCB3aGlj
aCBpcyB0aGUgZ29hbC4gVEw7RFI6IEkgY2FuIGNvbmZpcm0gaXQgd29ya3MgZm9yIG1lIQ0KPiA+
Pj4+PiBXb3VsZCB0aGlzIGJlIGFuIG9mZmljaWFsIG9uZSBvciBzaG91bGQgSSB3YWl0IGZvciB0
aGUgb2ZmaWNpYWwgcmVsZWFzZSBhbmQNCj4gcmUtdGVzdD8NCj4gPj4+Pj4NCj4gPj4+PiBJIGhh
dmUgYSBVcCBTcXVhcmVkIFBybyA3MDAwLCBzbyBJJ20gYWxzbyBpbnRlcmVzdGVkIGJ5IHRoaXMg
Zml4Lg0KPiA+Pj4+IFBsZWFzZSBsZXQgbWUga25vdyBvbmNlIHRoZSBvZmZpY2lhbCByZWxlYXNl
IGlzIGF2YWlsYWJsZS4NCj4gPg0KPiA+Pj4gQW5keSwNCj4gPj4+IFRoYW5rcyBmb3IgdGhlIHVw
ZGF0ZSBhbmQgZm9yIHJlLXRlc3RpbmcuDQo+ID4+PiBUaGUgQklPUyB5b3UgdGVzdGVkIGlzIGEg
cHJlLXJlbGVhc2UvZW5naW5lZXJpbmcgdmVyc2lvbi4NCj4gPj4+IFdlIHdpbGwgcHJvdmlkZSB0
aGUgb2ZmaWNpYWwgQklPUyByZWxlYXNlIGFzIHNvb24gYXMgcG9zc2libGUuDQo+ID4+PiBUaG9t
YXMsDQo+ID4+PiBUaGFua3MgZm9yIHlvdXIgaW50ZXJlc3QuIFRoZSBzYW1lIEJJT1MgZml4IHdp
bGwgYWxzbyBiZSBhcHBsaWVkIHRvDQo+ID4+PiB0aGUgVVAgU3F1YXJlZCBQcm8gNzAwMC4NCj4g
Pj4+IFdlIHdpbGwgcHJvdmlkZSB0aGUgb2ZmaWNpYWwgQklPUyByZWxlYXNlIGFzIHNvb24gYXMg
cG9zc2libGUuDQo+ID4+PiBUaGFua3MgYWdhaW4gZm9yIHRoZSB0ZXN0aW5nIGFuZCBjb25maXJt
YXRpb24uDQo+ID4NCj4gPj4gVGhlIG9mZmljaWFsIEJJT1MgcmVsZWFzZSBmb3IgVVAgU1FVQVJF
RCBQUk8gNzAwMCBpcyBub3cgYXZhaWxhYmxlLg0KPiA+PiBQbGVhc2Ugbm90ZSB0aGF0IHRoaXMg
QklPUyBzdXBwb3J0cyBib3RoIEludGVsIEFsZGVyIExha2UtTiAoQURMLU4pIGFuZA0KPiBUd2lu
IExha2UgKFRXTCkgcGxhdGZvcm1zLg0KPiA+PiBCSU9TIFZlcnNpb246IFVOVFdBTTE1DQo+ID4+
IERvd25sb2FkOg0KPiA+PiBodHRwczovL2FwYzAxLnNhZmVsaW5rcy5wcm90ZWN0aW9uLm91dGxv
b2suY29tLz91cmw9aHR0cHMlM0ElMkYlMkZuZXcNCj4gPj4NCj4gZGF0YS5hYWVvbi5jb20udHcl
MkZET1dOTE9BRCUyRkJJT1MlMkZVUE4tVFdMMDEmZGF0YT0wNSU3QzAyJQ0KPiA3Q0JpbGx5Qw0K
PiA+Pg0KPiBob3UlNDBhYWVvbi5jb20udHclN0M3ZGIxNzJjZDUxYTE0OTVlNmM5NjA4ZGY1NTAz
Y2Y3YSU3QzU2YTJkNGJlDQo+IDlmZTM0DQo+ID4+DQo+IDMwZWI1Mzk3ZTEzYTQ3NDQ4NTclN0Mw
JTdDMCU3QzYzOTMyMzE0NzAzNjcxNzE2NSU3Q1Vua25vd24lN0MNCj4gVFdGcGJHWnMNCj4gPj4N
Cj4gYjNkOGV5SkZiWEIwZVUxaGNHa2lPblJ5ZFdVc0lsWWlPaUl3TGpBdU1EQXdNQ0lzSWxBaU9p
SlhhVzR6TWlJc0lrRg0KPiBPSQ0KPiA+Pg0KPiBqb2lUV0ZwYkNJc0lsZFVJam95ZlElM0QlM0Ql
N0MwJTdDJTdDJTdDJnNkYXRhPSUyRkglMkIyODVNdDIxWg0KPiBoJTJGdERGDQo+ID4+DQo+IHpZ
OWVZaDZnM2NkbTU5SUNNZGdwczBoYXBwNCUzRCZyZXNlcnZlZD0wKFVQJTIwU3F1YXJlZCUyMFBy
byUyMA0KPiBUV0wpL1UNCj4gPj4gTlRXQU0xNS56aXAgUGxlYXNlIGdpdmUgaXQgYSB0cnkgYW5k
IGxldCB1cyBrbm93IGlmIHlvdSBlbmNvdW50ZXIgYW55DQo+ID4+IGlzc3Vlcy4NCj4gPg0KPiA+
IFllcyBJIGVuY291bnRlciBhbiBpc3N1ZS4gSXQgbWF5IG5vdCBiZSBmbGFzaGVkLCBpdCBjb21w
bGFpbnMgIlJPTQ0KPiA+IGZpbGUgUk9NSUQgaXMgbm90IGNvbXBhdGlibGUgd2l0aCB0aGUgZXhp
c3RpbmcgQklPUyBST01JRCIuIE5vdGUsIEkNCj4gPiBoYXZlIHByZXZpb3VzbHkgZmxhc2hlZCB5
b3VyIHRlc3RlZCBCSU9TLiBNYXliZSB5b3UgaGF2ZW4ndCB0ZXN0ZWQgYW4NCj4gdXBkYXRlIGZy
b20gaXQgdG8gdGhpcyB2ZXJzaW9uPw0KPiA+IE9yIGlzIHRoZXJlIGFueSBvdGhlciBzdGVwcyBJ
IG5lZWQgdG8gZm9sbG93IGluIG9yZGVyIHRvIG1ha2UgdGhpcyBmbGFzaGFibGU/DQo+ID4NCj4g
R290IHRoZSBzYW1lIGlzc3VlLg0KPiBCSU9TIHZlcnNpb246IFVOQURBTTIxDQo+IEJJT1MgcmVs
ZWFzZTogNS4yNg0KPiANCj4gLS0NCj4gQmVzdCBSZWdhcmRzLA0KPiBUaG9tYXMgUmljaGFyZA0K
U29ycnkgZm9yIHRoZSBpbmNvbnZlbmllbmNlLg0KVW5kZXIgVUVGSSwgcGxlYXNlIHRyeSBmbGFz
aGluZyB0aGUgQklPUyB1c2luZyB0aGUgZm9sbG93aW5nIGNvbW1hbmQ6DQpBZnVFZml4NjRfNS4x
NS4wMy4wMDgxLmVmaSBVTlRXQU0xNS5iaW4gL1AgL04gL0IgL01FIC9STEM6TSAvWA0KVGhlIGFk
ZGl0aW9uYWwgL1ggcGFyYW1ldGVyIHRlbGxzIEFGVSB0byBza2lwIHRoZSBST00gSUQgY2hlY2ss
IHdoaWNoIHNob3VsZCByZXNvbHZlIHRoZSBST00gSUQgY29tcGF0aWJpbGl0eSBpc3N1ZSBhbmQg
YWxsb3cgdGhlIEJJT1MgdG8gYmUgZmxhc2hlZCBzdWNjZXNzZnVsbHkuDQoNCkJlc3QgcmVnYXJk
cywNCkJpbGx5DQo=
