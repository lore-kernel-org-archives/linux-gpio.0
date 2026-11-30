Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796017946;
	b=EVlO8o/fbkOCvz2OCPK1VzOwYL92hbpc8ktz5QbzqX0+fOgFtO+PVN8ie+qzkeB4aNEc
	 SkDpXRx9IQ0MhyUlPMu2Fn5+61ZShzZO4VDnfx2XAeN4Fi9wVzrrZhrKsdxWt5iFvjB0J
	 VnWgDxXT07OgpLAe4F9kNj6e0ZeTCdghtQeWV8FvhrQq6aDOO02/oNLgWQd255p8ezJ21
	 W+QfP7klzwEuhEpcEDXufXJ0wNjo/ts94cJlNUK7DdUtxmXJakW2t1nBGIHI0HKYjjoCT
	 p3zWQj6FrDe9abdaYULfriBfYYiVV0eGVXDkChTnxLbYeuvMLvtzqcwvQRl76HQcO7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017946;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yhk8c0Vb7qVFCF+bmYOG6ofNhkyvcF0w8CYg/6w1id8=;
	b=ccKr4XBFT35aQ1qWGR0aMQc5g3N4noLxLIwIBEJz1rTCw8rHv7lAoAgaB/uNM9Wz6M7y
	 kFahX740Qv7QjqE2w2qvZxs46H3qTBPYXye5TDR6tGXAeXmge2OuhsS9XPAPShMZpScbW
	 iScO9z9jW1CeX5qS8KnzInDgZ7YgQiUm/ooRdiTHIY8Kn2b2ggME4tHJITALwZqSAsRW1
	 swRvDC8K7damHvHii6HikHDj2xbdQzVeCPC24KbgtcuwEp5R9By37X+ZeB0npEI/Mwh/f
	 zcVO/0hfKMy5gUA7eiKIrD0BXTn6Zp8tRZS0W7bd4o+/yN4olg1qOV+/kXzN+nUI2Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ne0b9Llb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.21
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011021.outbound.protection.outlook.com [52.101.65.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B802606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 05:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B802606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ne0b9Llb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mjhshebJZojNF9JqsRBgHjMdCwVKJXJlL7NHMzcejWvZj0YdFRT/Aq3fUCRmpf/J4ua/w2r1Z468GVeq/jPnj2ynT8YdZjGbaii+fegDevDY3uFFJdcnGaH3Ke7TUFrY7M6LfPbv8fGV4o0GFUjOxF4dvdsngsp9tKkpranE9unWBALm9+wQmC+5YloYCOeMQ7RGv+oBpYEEW+4haqUPFKB649HHjnmQehSeebKZ8/kK4Nytr/fNcsNeVrtKwXBZTDdbLZPVro7e/Vwwx93VKxdqrA+pBQo3reKBAsvmoYACf4Wa8cHYTvO+EIQIVttlwpRRyaScZAx/xDEHsQCt1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yhk8c0Vb7qVFCF+bmYOG6ofNhkyvcF0w8CYg/6w1id8=;
 b=CMKCZsU/4Pm0jB7cbqXOQDauu9uyGX/Gtj4bfekhny+xoFS0ode5jw7s9I5oPdl+XAHBuXVWz/7bKxgI5FDbfPHEoRqZieTG/aFvDqijynFmBWXkkJa0yuK+u30HACoz3KoMOXa06/5lEUTW75vlgI8WaKPARZmUAiU+Qrr3cp5lLlGvuBtRzLYoNR/nQZ0l4nOFLh2YRGyQCzEs9zlp8oU38a77snv3xigdoWtCL3FF2CHQeEeU8p7sgJc8XyOo2Xb8ZfFKh07ZS0FT6K4BGEMgrtzOy7hsHURnIDP8Qqq9UwRogldBIfjmuY7d/dh9AcKoexqsy0zcAmvfNKUo8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yhk8c0Vb7qVFCF+bmYOG6ofNhkyvcF0w8CYg/6w1id8=;
 b=ne0b9LlbED+iFQ9T3w5tXdz1harTQHkzZDnW1OwT6dPHleopfazk42Jiskxv0CpTa+O4qRBJ17SKrwC6JVBQ69f2MjGkYgSdzPgJsmoeJG6UaCDS5L06jpNUcQJJPYBgfOa4U/nbl6OiXbgCxW0Fc8nGRvfTkM98RmuwYnq15T8EZhtrzN2w4CbHn0jhBpENODEsRjk4G7RPPphox5j8X9qL/27OK5iNVcVbQXunq1ndR9YhMZ8IUMpCgjWk2GeLAul9spzE+9qxN4DoXr/iHHpzfrFnC18ahM8k8dSK16piVd3DuPNDpw/LVck1AyZ5tyhRePfCxEzsJ+QxA/GMtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by BR0PR04MB346493.eurprd04.prod.outlook.com (2603:10a6:2c8:2d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 05:52:21 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:52:21 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	linusw@kernel.org,
	brgl@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	anson.huang@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: mxc: Register syscore callbacks after the platform driver
Date: Mon, 30 Nov 2026 13:49:11 +0800
Message-ID: <20261130054912.109644-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0230.apcprd06.prod.outlook.com
 (2603:1096:4:c8::21) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|BR0PR04MB346493:EE_
X-MS-Office365-Filtering-Correlation-Id: af51a708-f9fa-4f42-c21c-08df4ea619d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|1800799024|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	HcfhHIqazmgbIFg5npNf3lm38PrbR5GOhZQGs5U3jSyj7/XhiFJfDRp9Zn+F/myn/VM8sbt1g9Go+Uan0hLgoixiWzbgUVKhD2l3jbkavu9+E8LxDbgRNr82hwv6lsBtLqrKcc8SrYAzsTaGmdOvl9SvXO/JjN17JYUcC3edAAsJJnTWDJ2+YOYGJuW8HR2oM2uZbPeTrdEK/Xd+cQdMGw3wV6QfqiO2RFGSinKUK9ae0UW7uFb1d3KX5NwFfzi1YjBLFxKmIyeA7ltKAdaTzGPf7D9nixMs3ZnOBwPOZXVnQ1FvvguhCSUmm9SWqJwbxXBtklQ75y61HLL9WlktUVmUIJXJvQFLZMeay8hvbsqTIL47NC6W7TFsf/o9RM7EVefv//Vlfwx9KematlqBusMDdCN4q6rG3xK0i5Qt59Qy0/805iMHMZNV46bh8GyMoBnDWw6BVgiaqBkSw86gjct6ZkUptqECPtUfIjJckLqanXBF7P5DU+Y+4Q4q8Qa13Jg0thjpEoK+/KUuUl95qSnd6vuIH6s9REmm58lBi5mfOlSj+zeH1cgt0eJyYyHfiyYi2lLgwX7P8ILivL+Bt33K0l4Q6AXsdLki7eucLndE8VDLsmj5sPm9SBIklmniO0ltdwaSzQt4uJ9kp/7Z5+WtDPMkfK9jp80INO+QEuU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ykkU8+WxzgT/4IBUDt+/bTytNjN80FXX+L72v4hZQ3ouk0V6/4qTU8sgcwi/?=
 =?us-ascii?Q?9yek2kR1w9ZS3Nux+JOhwwZq5mWWuSWvJWxfxRBV7j3Cf1GiWmcFv24sbE72?=
 =?us-ascii?Q?PgIXlibTpt+T6wUsdjlb6URQ7ye+iSwGM3ybhkJryTb5rSoHYsFy9EUGQvHE?=
 =?us-ascii?Q?u2mestGXVxNtWD9zKXNr2hpXzYlUX/ApnEkKnei/sVB92aPTFYsmL8euFHGR?=
 =?us-ascii?Q?ksTRAtpStrW1cxegqlCuS6NA0ASNabtj2nVBiclht6qX88PIVEXNjTDxO9mi?=
 =?us-ascii?Q?G4arApindiwp4G8WFsycPIPZAtdTJKrgtD+tJYrAoWFnOvFOOI0hu7czZXY4?=
 =?us-ascii?Q?CPHKQJ9hL5PEy0axB3QzSQTKJ9eE4pJNFolNTTC/8swizDo+GoGzty2oAujk?=
 =?us-ascii?Q?kHGZ7V32LBQz9vlCzgGB/doJLbEIUwx4f/ziAHDahHUTtOJiFNvilcR2VDm1?=
 =?us-ascii?Q?//cWa1noBp4y1WfX6JEPX43Q1F0tCFHb3pRGPc2UiM+NF2gNbmdQb4GwKaj4?=
 =?us-ascii?Q?W7XcSl6My2+JmttH1N3IQA+x/CZmukP9Hr8c9oOiFAoYLY9QwjeN8APCcvvU?=
 =?us-ascii?Q?RhI8G2RmffRAbeUxziGSaki8XOCblDMK3eotytueTO0Tbn1FxYwuYNe/dVEZ?=
 =?us-ascii?Q?u4bq3m2LER1AWh+WsWeGUNSPNB5vyaX6muVTvy/4V50kIJrnAjHuUNMKSdrT?=
 =?us-ascii?Q?hUGL16xhXlwdqg0bO5wpJ1ODjMx/jWgzt1BWypK7j+qu3uR3NhqTOUi6YYy9?=
 =?us-ascii?Q?DouixYZUNnscMXuWFhWdA67pZuvaLFtgG06zz/AsvbN6plxe7cqstGNzfMr9?=
 =?us-ascii?Q?g1APaKZzZ1qHeQR8AiX68nR0/zNHgkT0h+VgetDKg4BEuwSjkh+DcK4xzDU5?=
 =?us-ascii?Q?kT9kJ99hob5/lBBgqJyCoBc7Gm1Uwfotmd+RU4pp6D9dwa/7diHKcaHON2r7?=
 =?us-ascii?Q?dyIAd23Jq+Yj120L22ovvmZkGdNcuNJEbw8hQdVSvuXYM97cBR9gYcUPaUfO?=
 =?us-ascii?Q?1Q3ar5J6I6S4bGLfDnBigHYHmdVxr6Zs0kZuFn9XfpMsnoQw8GusPRU7VGJO?=
 =?us-ascii?Q?ZJOC+ptiFTpjF3XlvGdcOWNsbl+nojoKOKhj0z6499qis2cQzNeqRbTj9NN5?=
 =?us-ascii?Q?lUYkwb6qh4qhehjAT/v9TP+L3x+1Mab+EYD6WKwFyT33nIdiL2x8e3j+75s1?=
 =?us-ascii?Q?umtZczDPmvei+2d8PX8KxiDAOk9Ox//nvTDk7HUPui7sasCNIaWqMJb+OPHX?=
 =?us-ascii?Q?l2SXplgj6F15qlcNsXomUBwlFnavbuT2XVTqJKLh0A3Bol1WotoVYz/MEWKj?=
 =?us-ascii?Q?61wQZ31wbOmDmRd0BWV0kRoiRcPEvNXvt4UV5bpIwlZMLsnZgA9dMz1l9JC7?=
 =?us-ascii?Q?mrdPxRwwR+GLFoSsa1J7FdkfFMPEg9bt/fsw/fdRtq1pUgngcPngy1iGDEpK?=
 =?us-ascii?Q?6BSUZJpN/pBIyjO2A9zQZjepaTVJckSwF7WzSteP84EZyz9E8SCt9R4DQnzp?=
 =?us-ascii?Q?Qx0x/Pr4ZMAmzeOc0sumpMxSLZlyPPH6aXqyOA5AXFnp85FYePMV9WnkgljS?=
 =?us-ascii?Q?NR9tzK3vq9j8zpxoz0vANcxdYvHoJG+7Uzz+LnaSwY+2LTm01biqixd7rTFh?=
 =?us-ascii?Q?cii1mYQQEzFdk7/eBex7xqRwDJ9z7/VzzAcPokCVmWhHs9EfhwsC1KFqlIAj?=
 =?us-ascii?Q?+/gnU7ThPQk6dnzHjgERltygyOjsZalo0WieWpWEjjQdZj/ZyjGq/pRAPaKw?=
 =?us-ascii?Q?83QRk4FFvRFelpPwtOsWL3mWa5ge7xcg+aDcDmRuuVdhbzAWg44a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af51a708-f9fa-4f42-c21c-08df4ea619d7
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:52:21.6760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ONozoSW+TxYNuLaRp6rssaeeqScBb55gXbZjaw1Q7Qqes/JLlW7Bn9QYsRJQzHmCGit7w8xXEioHg9LRy7t5kQ7iWVl2PVI/FN9p2y+Itvai7635XJ13uTanOhzGY00V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB346493

On Fri, 27 Nov 2026 19:33:31 +0800 Tian Xuechen <202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> If platform driver registration fails, module initialization returns an
> error with the syscore callbacks still registered. Register the
> callbacks only after the driver has been registered successfully.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 1a5287a3dbc3 ("gpio: mxc: move gpio noirq suspend/resume to syscore phase")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
