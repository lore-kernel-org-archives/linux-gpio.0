Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178896;
	b=aPy9eYxBx3Q0h7B4sYuq0OmfY9w8IB0DxI0j6Cz6vOsufoL7sUMPQf83vg8uo6i8EIt5
	 3i5UMzzgk6/4zPjl5ta7EypMPO4vBW3v1Nc8BB4TQOwwkNVyJQiDpNcp4bxMimGP7sKOg
	 KB/Q/Ub4hCpMKTtqQ7ostB1CVOu9oVrK2oONfvzxNa5ICXJDkVIqJ9ONMZ86IGhdvFS+I
	 g9Bb2j6Lpi9Ud7KSVtpzrENbB7KSn9PDDM+WN2hX4pMwjK9rwqwtEb5a8paEy5V/ftgqW
	 av2ecbekO727uJTPuX4c+1oMIflUsp2liSeAvkcMI5IgvSD2kYnkVyegVqnDJgzF3UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178896;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:From:To:Cc:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MRl9gbWO82Y8hk/SYrMP3FarIIFFn5yNf4bPEl0EAgY=;
	b=mRJd6+Xk4M/ZNvHWQ6zQuMbRW5Gclhhb4+vc8VDGxIhEXC0FiIAromuetVAst7+bsdlH
	 d2PptVgEMF5Tz8uq2sUN1gIFDlzDSBA63Uj10G3BsRZuMeM3Ts2BImeveYp6Qe30X19FG
	 w1budVzfIYAODiALpGdSejP7AUV0OlHfLjcPErp2Yway26g33/R4kYBret74/zB5FmpW+
	 dreOTCRVXXigcw1DctYaMSvkTc2umXpWhPIoU/Uhb4XxSVJeDxzC1xBcz0HV9i7lVIIXj
	 OgRFIvc3a+sFsLNYA4UL52Go3mbQY4I4kmg1OE+8NtEbUJHQVBVOI9rc3i/fUzuE5IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=P8yswxXV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.108
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022108.outbound.protection.outlook.com [52.101.126.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF14606A31A;
	Fri, 25 Dec 2026 06:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=P8yswxXV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i9Td2LKXyG1TkI8Jc24QnT/8MZBO+A6PCuqFuY/CmUlGrt3FPZjYwqGHTh5n7aiA1GgwjlhD5qHDdSUz0mn3O4kGxQwWrGRTdnHo/jIKZ8CQrb4daDw4RPuKkju/lX+RMIwewddc8KPHXPbrKNUWNW6BHigEycB2iUvEvkDwqKEY3q41WBIlrm3g/ZiMpilzJ089mTFO0wr8jQ0Wta2AycosARwaSTh4sNFkzQk499VIGDwANYE8r9z/+qSd2emRbn1i9Av0/hMQvMRhqUy7QQeFmgtyjdtLDNLrDJNbLAca3fdzEHubMJuegmPvgl/RO1itofUR5T+HrtySkQu7gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MRl9gbWO82Y8hk/SYrMP3FarIIFFn5yNf4bPEl0EAgY=;
 b=fxLT5oY8UiUHN9uNRpCjizDpNVF0oqfN/q9ztHu0gPq/5uoOj29yzROipFoqegaCsWemmvrLwcLRFTZAwFck8KbyqUuCwbcxUPEvN3MoJRpH8lrp4ImWRJt3iS1VkIOhs+uCZ0XMjJwBzMNbhE83Cm5ji901Xa6yzARxnRqwPS0SRg2M2oOxJaoUjiXTzfYxdgn6XFEYveDqU22z6lDw2aDGiGapqT9/OC+0WViPvVwBOxD4P1DcqZ9Kpeslv8LN9cOjyV52x18WMMNgMmJ7TsY3RcsQtLY0jOvtt/ibtuwL6k9g/mS5tas8tKp3KQ38U+VKfJ8DExeX44yG2EGm9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MRl9gbWO82Y8hk/SYrMP3FarIIFFn5yNf4bPEl0EAgY=;
 b=P8yswxXVIoHJx4q+kIJB5XjpENFEpasaTCev2rDtBAg12jmgZhnnHttX5eFtB4Q20ITfMfeHS48ZGySgKP+FTQ4NKGDObC14tgZzZl55KIUKwQ+IO15ZMxa+pxbLXDpHr6BTGGqdozIN9vbNo3RsEFwUgok6ffPo24o1FK/4PNoDzZY8inPd3O5Db/kazRlHUAM3GKhNBivvLGmoNBEFS+2gXrAb0Sif7mf2e53inyJrGylB+9PJAPlCbLRiTkuImbYtlY6QoCCZnWwLbXhG/cIZtY7gKpxStxAO6Jh1w6s+l8n4p5UosLg/C0n+L2y3BA6vis3zLeWr0zP8JNuFYA==
Received: from PUZPR03MB6888.apcprd03.prod.outlook.com (2603:1096:301:100::7)
 by JH0PR03MB8667.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 06:08:08 +0000
Received: from PUZPR03MB6888.apcprd03.prod.outlook.com
 ([fe80::5fc1:b7a:831:340f]) by PUZPR03MB6888.apcprd03.prod.outlook.com
 ([fe80::5fc1:b7a:831:340f%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 06:08:08 +0000
Message-ID: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
Date: Fri, 25 Dec 2026 14:08:03 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
Content-Language: en-US
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
 <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
 <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com>
In-Reply-To: <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0029.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::9)
 To PUZPR03MB6888.apcprd03.prod.outlook.com (2603:1096:301:100::7)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PUZPR03MB6888:EE_|JH0PR03MB8667:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30b982e7-62fc-4bf8-8aff-79173a2528a4
request-id: 90a9ac75-9fbd-4bd6-b125-08df624d7286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|261223233116899003|1800799024|376014|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8k9bTQRkta5qJkBw1y7zMixeUkFYGEyE2evgP3URgiHwZolHqpzxULPRR1PBCatwbsNXXBGgH6yPZpT8kDYwiovUHsoCXpDN4iw56RJ/KDlg2Be40rh7S204Th5gOAW4BaEhfs7v7elQisvDop6tYK3YDDJnMyTEErrQ6D78k9W4yFIz7pph5ZohV5eBgyyDQi8M89SSQ/eta533B0Y1DOXfxmpIQwFwO5uT6FwNGsGO3cjZNxo9rxVYX8GGtfeW1GLvFN3ZlUH8Y9ldkMAJxZwneah4fOfof1jrwETYNwyLmlBVQo9uv7iHrc+txsg0mJW/SoEzVsMEmKK2CDYv5NG6tbibqD+ONjx/tQ3BMIHUCcLFr85vJPfE0FmXBZHm/F8XNCcC+PUg3DkpRr4DKqd2XceU9+kguqGH9/S/4ml/YZesuofDe8bl6vvDj+gBGtwN5Wfcu3njGGSRT3gyePka8QOZ7dwn+pM0tUWOR4/vOvtjDz+MU7jSBnneoLdDzkbka6mmbS5rIhyruyyJRt5g+IeSXBnB6y5Pj9cRoaRHcLaqX2hYHXvQFKjrCl9dNkeKlBDZ13S6CQyHDVg5Ydj/hRCZlRGEPTWk+bk7f6w9MCigc2roAtRBlt06di3MTGCsZ7Fmf8jsKpulPOgbULEN8fztqkmqKt0+xrErjC4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(261223233116899003)(1800799024)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VXZnZUpDME1YZC9XSCs3TVd2Q00zV3JwK1N4ZlpTYmlUUHN1TEgrY09Rb0hv?=
 =?utf-8?B?OXhCRVp5R2hQRnVIM3ljOXJod1RxcUFhaVh0ZnlIVlFndzBVUThFanpScFBX?=
 =?utf-8?B?SnJsalMyRXF1TmYzcTIxWkRsT2tERXhuODVYYlJsb0kzU0hsMHFIZUZ0WGli?=
 =?utf-8?B?dlBOT05ScmExMUwwYW5Ba3I0UUdhT2xOT0U0MGd1eW43SzkvSElORFFXdy9q?=
 =?utf-8?B?Y3JRaDk5ZVlTZVZmNHVWMnVwZkVSNWdCT3lDc2dEM09tNXk4RVcwWDVDZndq?=
 =?utf-8?B?UXZ5Nk10Y0ZxV0FwNGxYY2kvSXNkVWRzVTlxU0VRQ2g1eldhWDFJQno3SGJB?=
 =?utf-8?B?SWowaEF0M2tCR1NrV0s3WjFPSEluU2J5R0lKVHR5b1JBOG9scGJHUkVtS1o3?=
 =?utf-8?B?azIvUTlCdXpJcm8wUG9mM0dPUDJWbmhSSGw5SlFKaEZZNDNFMDF2S1A0alV0?=
 =?utf-8?B?cWtYME00dXNNd3A2T3FqV1JaRldQamVST2x0MjhLTHJRd2VmOFpIQVkxbFJR?=
 =?utf-8?B?VVFuam5LRi9ZSXA5WkY2Y1dScUtlZVF2bnJVM0hhSi90eFVmZDJpMTNxM2NC?=
 =?utf-8?B?aXpDNDF2eHp6VXE1U2dqNGt4V0swUGhKVzRPRkc1cVRiVnNTUVhJbllGWG5z?=
 =?utf-8?B?ZzdOZXpoZG50cTFPRWo4c3Z1ZVVsbTJINjNzejBVU2ZRaE05MUZFcEhybzRh?=
 =?utf-8?B?eGJQYmtTNnpTaWVleW0rVEFlamptUStUM2tJQU1IS3B6SE9zS2NSMnQ4N1hr?=
 =?utf-8?B?RlpCdGp4TUtJU0tzbFo0em5UYy9GdWZsQXpqSnpqdHhSQUxnQ3Jqb1ZGZHZz?=
 =?utf-8?B?RzdjNTVpcWJSR1c3WVpraWE4Wk0zUlNMc1ZqWHpvK3pIN1F1QmN3aDBhRHVu?=
 =?utf-8?B?cVgycFRHTVhJSC9NeHExemFmOUhDQXZnYUVGTTNDdmhOaTN2TkFhSXpaOTQ0?=
 =?utf-8?B?cDlJUE5ERUpLalFtNHVTdWpMS2RsOXU1dmFvRldKakZUdCtaN0FLdVpkNTZw?=
 =?utf-8?B?K21TNDZZQlp0TFM5NTNYZTRmamVNTzljVFR5aHVwaWNlMFpZRjBXTGJ0ZUUr?=
 =?utf-8?B?K1Q1MDlYakMzaWkvaGMvL0YxUzZHdGRYaVhYbzZiUXluR1hSMDNPcmgrTW1X?=
 =?utf-8?B?M3FzQko0RnJCTGQ2TWIxMS9BU2d5L29MM1JKczRBM3ltMG84eFplZjd1M1pu?=
 =?utf-8?B?NTlzaTE5QXpmUytZTmxtVk9IZElXU0FFMnRHYU1oM1h5QnJvb2pSa0cxSzVO?=
 =?utf-8?B?eFNnYVVTdHduSThyS0txTjFrSllqRjM0K1NVMWw4SHoyeFgrd05IWUJPSmlo?=
 =?utf-8?B?a2VZVUlralIyZ09reXYxNVFudUc3eDhoYnN2ZmROb2Z5MzFLRWM2L2tZMWZF?=
 =?utf-8?B?ZDFOc2d1bUxrS2VsOWZkbHhXWlFGYllPZFlsb2hiTko3RHNqeU5ZOEdWRHlt?=
 =?utf-8?B?eU9Qd1VEcmVoTjM5SDkzbTQ2Z2JUazkzNHNhU3JZUUY2eTB1aFBOTnVrWFYz?=
 =?utf-8?B?WGV5b20rOHBTWVJ3c2MzSFdqVU1ZaUNMbVV3ZS9ERVFpenZzbEJxcEhhOXc2?=
 =?utf-8?B?QU1EMWNHaldHQTNtem8zU0xsWEdNMkNBVENsNnlUQm9BK0VMR1FkZFY2bXpl?=
 =?utf-8?B?NCtkc0JDeHR3dDJabzMxQWNaVHZSZzdNeFQzU1VDK1VsVS82bTAra2hVc0VO?=
 =?utf-8?B?dVJxdTlDQ0FyUVRHekdRYmc1VENzWlp0ZVBpMU9EZDBmcXcwYlNwYm93UEMr?=
 =?utf-8?B?Wng0OFFpa2M0N1g0dzJ5RmNlanlxa1E1c0h4OEZ0emhUKzRpMTVUTzRENm9l?=
 =?utf-8?B?d3RTTEg2OHZoSTkzV0hoL1lUc2pLcGlSRDc5ZytqWkRwbEtVU3oxY2NmeENr?=
 =?utf-8?B?U3NVMStRR0xpMGxreTRQNmF5Tnh6dXd4OVRXY21yb043Zjh4NWY4Z1VzM0NE?=
 =?utf-8?B?aCs4a1hxOXA0NUhNRm9DQjNFVWNQQVJyNkxWZmhCT2hZcnhRY0trNHF4U1h3?=
 =?utf-8?B?YjlZU0dTS09Ta0FRaHJPS3FQaFZJejZHZ2Z2YUxDYzVlL09oc09hK1gyTDNR?=
 =?utf-8?B?QlRiaTQvVEVZeHRrUEdabzlkRENhVUpOcEIxbXRQLzVBaENOUkEydjdZRk9o?=
 =?utf-8?B?TDlMOEMxNzIrWFl4Q3BncTY2aVdzckIrWk5yY1dNVlQ5RHQ4RHJGY0kxb2Vo?=
 =?utf-8?B?MDN1cVA3U2ZKUXFyQ1ZaR1RFSGtVdVk2QkRQZE1rMWVBTytYNmZCMnpxS2NV?=
 =?utf-8?B?KzdQREVhV1k3Mm1aT3ZMZTUwNHpGMW5KM0JGcmxnM1FUZ0RDa0tpcit5dlkv?=
 =?utf-8?B?bEh3a1pYQndtR1liMmZlcTM0ZWowaVRmYXRtUkVWb0hKL2ZQQ0xWeUNaVDky?=
 =?utf-8?Q?2w0lBR4j7OGhbmqY=3D?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90a9ac75-9fbd-4bd6-b125-08df624d7286
X-MS-Exchange-CrossTenant-AuthSource: PUZPR03MB6888.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:08:08.5241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7IUe7uNk/OnWYK5a1d6EsemHHJsYN+FYP90WIM9c6gx0orEgMnl1wD6Vvp7v6mfnT9K5hPsUv5s/+q2c9lBy9lWz5g9bn2RWOW0WhsUBT10=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8667

Hi Mayank,

     I've looked into the code. Regarding pinctrl support for the GPIO_A 
bank, we could modify some code to allow the DTS to handle this case 
similarly, without introducing any special handling in the pinctrl 
configuration.

  sc2_pinctrl: pinctrl@4000 {
	compatible = "amlogic,pinctrl-sc2";
	#address-cells = <2>;
	#size-cells = <2>;
	ranges = <0x0 0x0 0x0 0x4000 0x0 0x?>;

	gpio_a: gpio@? {
		reg = <0 0x? 0 0x40>, <0 0x? 0 0x8>;
		reg-names = "gpio", "mux";
		gpio-controller;
		#gpio-cells = <2>;
		gpio-ranges = <&sc2_pinctrl 0 (AMLOGIC_GPIO_A<<8)+14 2>;
	};

	func-xxx {
		group-xxx {
			pinmux = <AML_PINMUX(AMLOGIC_GPIO_A, 14, 1)>,
				 <AML_PINMUX(AMLOGIC_GPIO_A, 15, 1)>;
		};
	};
};

However, when GPIO_A is used as a general-purpose GPIO, its offset still 
needs to start from 0. Otherwise, we would have to modify the GPIO core 
code, which would involve a significant amount of work.
{
	gpios = <&gpio_a 0 xx>; //GPIOA_14
	gpios = <&gpio_a 1 xx>; //GPIOA_15
}
This brings us back to the inconsistency: GPIO_A14 would use an offset 
of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite 
confusing.

Therefore, I would not recommend making this change. Keeping the offset 
starting from 0 would result in minimal code changes, and we could 
simply add a brief explanation in the DTS comments. What do you think?

  sc2_pinctrl: pinctrl@4000 {
	compatible = "amlogic,pinctrl-sc2";
	#address-cells = <2>;
	#size-cells = <2>;
	ranges = <0x0 0x0 0x0 0x4000 0x0 0x?>;

	gpio_a: gpio@? {
		reg = <0 0x? 0 0x40>, <0 0x? 0 0x8>;
		reg-names = "gpio", "mux";
		gpio-controller;
		#gpio-cells = <2>;
		/* datasheet name GPIOA_14 & GPIOA_15 */*/
		gpio-ranges = <&sc2_pinctrl 0 (AMLOGIC_GPIO_A<<8) 2>;
	};

	func-xxx {
		group-xxx {
			/* datasheet name GPIOA_14 & GPIOA_15 */
			pinmux = <AML_PINMUX(AMLOGIC_GPIO_A, 0, 1)>,
				 <AML_PINMUX(AMLOGIC_GPIO_A, 1, 1)>;
		};
	};
};
On 2026/12/24 18:09, Xianwei Zhao wrote:
> Hi Mayank,
> 
> On 2026/12/24 17:44, Mayank Raut wrote:
>> On Thu, Dec 24, 2026, Xianwei Zhao wrote:
>>> SC2 can reuse the existing pinctrl driver for the new architecture,
>>> pinctrl-amlogic-a4.c. You only need to provide the corresponding
>>> bindings and DTS changes to support it. There is no need to add a new
>>> driver. You can try it out locally.
>> Hi Xianwei,
>>
>> Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
>> out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
>> test it on the board and drop the new driver in v3.
>>
>> One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
>> They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
>> PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
>> you rather have bank A described as 16 pins in the DTS, or a small
>> driver change so that a bank can start at a pin other than 0?
>>
> The mux register sharing is also present in other chip implementations, 
> so you can use them as a reference. However, GPIO A starts from pin 14, 
> and this case has not been explicitly handled in the current code. I'll 
> give it some further thought.
>> Mayank
