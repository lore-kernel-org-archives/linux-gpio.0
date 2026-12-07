Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663716;
	b=T11x6Cv9UjWVxxUBHnjmM8Fv2Jx1gj7jFoOXMeEwjUfuHKnFjbgsKTKlPRqNBZVFG5bZ
	 TtSnCxTkYsy2l6yahdpIP2j7GRhUd6+9fnkjsWpvXj4x6rll5XG0X2ppDf6/8h/C6HmRs
	 oU3+hih0zAu+k8sUdTr03qkgqh0gNs1Dxjpih8u0VvfKQUcJzeaHsfNTniGbA73Gz12h4
	 aHcmJimEaftizdjdFUz8Yw6K4HDU+py+1YjLZt57kvKgKTgd5TuW9WJykC7S8QnpaMlBt
	 F5xWdpvuhtXhkbIHT4iCZrDs4Qb8RvSGmJPAOsx4ohdBnmoRPZpmDW79aC+vcKDj+NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663716;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=O/0OsGeCSAo3oJU3ue52sA+9PXRVbEvNJ2zQ6GWWK9g=;
	b=3AOsEFq/R3exweS2EgYWHCYqmUoMscrueiFm5Tzr/IeFkCHb3HpLhPBd+LoRYgRJq/g8
	 RD0XbfUnb93i3XpJf/X/kdOC1HNeLeYkYwuAaAI6o8HCQZFAT9r9o3G3MYqG1tmTFuIhi
	 4OfMlw8ArJteIUU+sq7M0jPzaC759Tm8PKZ1cAUD35Gz9FcPDLoIT4JFoRhax3O2qLmvg
	 vC05q8pfN4da4VGbVElIH//4jgNBaDaD4zz/YpQ9qZ4encxzQ36lz7MWL7scY/6oecFoo
	 d+ICfTVuB/jY4R15EY2XwRZignahssjmUH08fJQAHMBPzdmSqAS/Pdezglypgxw/pAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Mh4Krz1A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011068.outbound.protection.outlook.com [52.101.125.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C23606A31D;
	Mon,  7 Dec 2026 17:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Mh4Krz1A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YdnVW4nVN1HKXxxnoPVx/kktSQCHT+vYrMzD72Mr9r/hQxg06KKbnLrU4QPiETN9DHfhW6T+3kuapmaxxL3iBRs6TnaiobrM9WZlfaNRMoUiF7MONGyWeseMwU5J2U0Gy9n2W+rDXzeCjXITVCfCy0kohct/j0S+3g7VidkV5jVJU5IxnQ2YqmJxY257xDEwgasxrNEQi1r7ml8nlLw2a4aYP1LXhlQucz1YiG8IxVPZYzFq68x0Ysd3KWT50AjFG5FDOY0d8AasCTbfY03X5ZprB2m+Ns2vu6aJhnmMBcvvJ1+nKQhq7/qkzKyD1cuUsr4rjznM6Mm2Zo/17Whprw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O/0OsGeCSAo3oJU3ue52sA+9PXRVbEvNJ2zQ6GWWK9g=;
 b=YKiLCdSPD8mP1fsvfDuXXtgjEsa8KaPJCS8P+VOpDgXoVC4bARf7cUYAviEttmFBxuACuJ3mPWi/b2S8ITcAh943iqhgrR7XXUW4+0gBZ8ZDn8DR1qhopkNNwyQMKc94rgksLG3QTM/YAYAjohlvsLCqQJsCOq5URHv8D/eiu2bJnlZ8IcgkdJyJ9O2P+knVPQKOopeZoIOz5FVccsP7DAY02NCryYTm0Ir0qmjYGAhQO4hWEb0/2TLAsEm1CgzkVVLQePxE1OC7unHd6uFLVue7BER11JozQL0v2UeaA9VIAdEi5agqQEQ+SmKkBL+6dzeO+pY3EiMv9m303R3seQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/0OsGeCSAo3oJU3ue52sA+9PXRVbEvNJ2zQ6GWWK9g=;
 b=Mh4Krz1AFufcWL754tm6rf0MQGfetG7RB9wzs70OX7IkPWxXSAeBjVf0c56N8B0X+Jja/zLutJ8mqkmJ4gdeHdXIXxXt8GadBeZPbSVDsK+taY9I8tsU+UOLdK7rRhZ51fKrBnTf4nCpzHK2QkXIKH/Eerw3ctwZw44WeO+VTr4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY3PR01MB11211.jpnprd01.prod.outlook.com
 (2603:1096:400:3d7::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:15:12 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:15:12 +0000
Date: Mon, 7 Dec 2026 18:14:56 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>, tomm.merciai@gmail.com,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] pinctrl: renesas: rzg2l: Add suspend/resume support for
 OSCBYPS registers
Message-ID: <axbpkJVlDKU0bUmb@tom-desktop>
References: <20261126-tm-oscbyps-v1-1-c9eb905c83a7@bp.renesas.com>
 <d0a2e244-1eb5-4d7a-8b7d-fc5ea4ccad5f@app.fastmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d0a2e244-1eb5-4d7a-8b7d-fc5ea4ccad5f@app.fastmail.com>
X-ClientProxiedBy: LO4P265CA0042.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::7) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY3PR01MB11211:EE_
X-MS-Office365-Filtering-Correlation-Id: 63fa80fd-c09b-43c3-1e28-08df5485a70a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|261021135927099003|22082099003|261021121427099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	vktJXMigawuqYaL6ojBtmnZ81G+IuKzUSD9aRlDMat+z8QiJe85p2kq/aSx3xLR+vmk6uoQyrfOBGCUbI1v7TjvpzOlFKzhoTIT1PlP0zftpgsdcBpiKXQbBhtkwxxMChmf8sWITqKuVEEm8s5hdaLlA0wXi5FwLShh4RRIpyoC6HywOEqy9C/QVxfgtwizwYu93To9dXz/TjRGEeHFsNtsFfg612+/617PpniCsJ+UFlKpkUAYvY2jMwCPhvfZwc+JqE7evxBO22SHFU7AFdcu3QJEAh0hMdO43upGI7grfgKKffdbhINzbssVKchIzqsU8CDCpKssJdxlIOk12EYHwlSmZFojvSH3yyCTdBTnoNHeD9j5/PbLB3Uvlv+C+MBjJ0czfyrar6QulmTZ2+8OAtG8nX7CIWc5Ec4dYbjbeLsLpcdRS6VaGqqsYQfHnyAX1h4u/wikcBh2AKwfaSR3HxnOFmA5G/blgTbunZpv9GX/rNFUrx6JFh11E1w9fDyPQrRAVbmVJ+mfj9fON82x2tZ9JCrpWa+GIvrCf6LrsE5H9yHdgiUAvtPHZTSls+oUAVTi5lsreH8Ni5QY4iJvleF3M7ZG2yj6P+mb8jrn5qrWFKUVuIlb6ulJRu7mNqbHDsRK2RsvDM0LJX3hIyuQcrBXV4ER6ZbBq49w0xYwbiZdMeI447j9ZiDA0UPuVwFTLpoB73sfJtMla765VYUGJja/kz0GXTNF9SfMkUvk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(261021135927099003)(22082099003)(261021121427099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6/4Mn66LAeEjcCb4XWupU1yBh8AMlzmTH78Hy/5N9AcWgDMtrpyPnPGJoSxi?=
 =?us-ascii?Q?CUkm3+q1JXcAlCm3QpvcvRJfKhHuCiVekCy3ZYzxYDDdT1zAEEOGBmvrRPgB?=
 =?us-ascii?Q?ftq73nv/HyLd58DMjhSjM3SHCDREG1KzVyt+tAQLeWYiW+F1yC3eajM09bt9?=
 =?us-ascii?Q?sTAy39lv6QT0Wgd6Iu58ss+Ob3cdwAip2BtAYokt4FTH8VqKwjAhkpQxPiOa?=
 =?us-ascii?Q?qe/ZFnliIKQDhjyNn7CFv09KKSmxw6Mlk6GOa2LyA/pVWYc2iuY7LWP1keOv?=
 =?us-ascii?Q?7iGXnRdWm1UB8+a4e+ekXUcQ8Iw3WqQw76lsd4DnUXJp5kw+Kc+cY5X9ro1n?=
 =?us-ascii?Q?v4haR4WkZwuHhfNpdewv/+CQ8deyL2clydq9OK5BvkxfRZU4uZfH1OLlk1tf?=
 =?us-ascii?Q?E5xvnpqH3PVBdWgvABxwmmGUOylVgjhq7VoVcxxJbxhJ+YG8RyA9XXxJayrE?=
 =?us-ascii?Q?15AQwFb4S4NpN7v1RSUcD4aErcvGSiJDuDY4futhBCKcpV5nh8qHR7C9D+TE?=
 =?us-ascii?Q?J1A9qQUslclJS1f2mr4dBI9uTB3MQIxj6t1Kjbwj2hEkIIjmpLlereazH0bX?=
 =?us-ascii?Q?0if2tNm7frY08cA32UpU5rmPlcRU0XbuCHrpiiruTuQfm0fv6d5KTT9MBG7T?=
 =?us-ascii?Q?aPd8x60xKhe328/p8ViikHq9+QSKdOsbkCJD+cIqupw3dOgZo2JEFlewgKwE?=
 =?us-ascii?Q?ebh1AKXSt73U64xYLJO17bni1wJd5Q1t2IHX2uHoGCszSjZIphmOcD4AMQeb?=
 =?us-ascii?Q?kerjVJDvTPGufZqlYJpAqrG8+ijJRLyh46O+E3I/Hf5nb+mf4oObeKdPkJpp?=
 =?us-ascii?Q?Z5NGjieGOOy2ty41uj1dKrmhWasuY/XXwBaOqNzHnsW0vCu3oa8VNBdwz4Ob?=
 =?us-ascii?Q?WsmEfmwJcu09Er9FTPhn0YHC/pIr2irwmpncipNxTOkisewdAIJZTCsZ1U/b?=
 =?us-ascii?Q?rJSanaJAiD0GWEH4SBrDxVgFqDhDOFrkKtavaKA7gCHbvq15dEEkIn+z6nuj?=
 =?us-ascii?Q?Oqai+aPUWtnsRzx7FimoEDdJsOlTo1nY2L/pNCTu84czU01vLvg2F1TWud5X?=
 =?us-ascii?Q?At5e1rVhRD24OCniCH2hiwCmG1ZoSperux3V7sw0ZDZENoo0CNyw+/jLfp/5?=
 =?us-ascii?Q?lXyb9ulHPCfUxnwVOINtFLrYT3pvfOGPVmh7TwQGyHQJ5oL2CGaIPNfnwwRv?=
 =?us-ascii?Q?j1ZekYba0jUMYQvX/PBHVO14UaAYMsBndAvvN1fc76SOrClGT4G2oTXQUV6K?=
 =?us-ascii?Q?P2vwPhzOqiQspllSfwNIpl49t/+CFvA5kb8H6CO7WuNkyIfl8m42bAn8TgZR?=
 =?us-ascii?Q?jRTfMO4z6Sc13jVfzQBqM++xZLQofapZ2NLKt/t14YGHiQNXMRTOvR3H4kmx?=
 =?us-ascii?Q?fSOjCBXVSm59383U03ki3k9HmhTa+Zm4togVDo9SgM/3go605l8a8A+Obexr?=
 =?us-ascii?Q?r4MoaWThoOH1TYOArriWYv9wPrzzRQYA4Qdz+puSYDW0dxDuu83JcEWQthyv?=
 =?us-ascii?Q?ZJRJiRA6mkY+hDhUK0g0sNQZScPVXUaf2CAoHjAahMzoK7DHDNN0MJtBRSoD?=
 =?us-ascii?Q?oX7CgQ9E5HUn470RTtvAA/11O0Odkv5V/ls4pOk9kVttJ86xV6l92qyZoWGt?=
 =?us-ascii?Q?ABSko1XLWHS2m4h8Z4Pppw3uGwAv74M0NxDJyQI2kfmSt7eTzz1ToeDh9IAp?=
 =?us-ascii?Q?ePRt6fL3pRJsoL/5sGEgAiZysJPise8bbANh8ySFYcpzur8sU8JBzmUlJVl5?=
 =?us-ascii?Q?+Oar38Poz9hSWKzmCYAhy/KxdMzPpE5hW/hfu1IThwhDF9KD5P82?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63fa80fd-c09b-43c3-1e28-08df5485a70a
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:15:12.0508
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: exM95HBbcpqFrCSPWgdj00mwKC87YNs0qUr1K+7SNEt7DwUbCazignoqabgmrYPzbflhLXhKzcWIDreMxX+sxdAI+ez6KVwyK+PrY8IkHtFkUL/kjzEedUiz6M/BrhX9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11211

Hi Geert,
Thanks for your review.

On Thu, Dec 03, 2026 at 11:50:12AM +0100, Geert Uytterhoeven wrote:
> Hi Tommaso,
> 
> On Thu, Nov 26, 2026, at 17:10, Tommaso Merciai wrote:
> > Renesas RZ/G3E supports a power-saving mode where power to most of the
> > SoC components is lost, including the PIN controller. Save and restore
> > the OSC Bypass Mode Switching Register contents to ensure the
> > functionality is preserved after a suspend/resume cycle.
> >
> > Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> Thanks for your patch!
> 
> > ---
> >  drivers/pinctrl/renesas/pinctrl-rzg2l.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c 
> > b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> > index ca2f36c46c39..3b58f55da76f 100644
> > --- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> > +++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> 
> > @@ -404,6 +406,7 @@ struct rzg2l_pinctrl_pin_settings {
> >   * @other_poc: OTHER_POC register cache
> >   * @qspi: QSPI registers cache
> >   * @i3c_set: I3C_SET register cache
> > + * @oscbyps: OSCBYPS register cache
> >   */
> >  struct rzg2l_pinctrl_reg_cache {
> >  	u8	*p;
> > @@ -424,6 +427,7 @@ struct rzg2l_pinctrl_reg_cache {
> >  	u8	other_poc;
> >  	u8	qspi;
> >  	u8	i3c_set;
> > +	u32	oscbyps;
> 
> Please keep all u32 members together, to avoid holes.
> 
> >  };
> > 
> >  struct rzg2l_pinctrl {
> 
> > @@ -4009,6 +4017,7 @@ static const struct rzg2l_hwcfg rzg3s_hwcfg = {
> > 
> >  static const struct rzg2l_hwcfg rzv2h_hwcfg = {
> >  	.regs = {
> > +		.oscbyps = 0x3c00,
> >  		.pwpr = 0x3c04,
> >  		.oen = 0x3c40,
> >  	},
> 
> I have mixed feelings about this: Linux never wrote to this register
> before. Hence if the value differs between boot-time and resume-time,
> that means the firmware treats it different for boot and resume?
> Shouldn't the firmware be fixed instead?

bit 9        OSCPW1    1h		Controls the power down mode of the Audio OSC.
					0b: Power down mode OFF (either the crystal oscillator
					    mode or the external clock receive mode
					    is selected depending on the OSCBYPS1 bit).
					1b: Power down mode ON (the power down mode is selected
					    regardless of the OSCBYPS1 bit)

It is currently configured by U-boot. Different board designs have choice
of either Bypass mode or crystal. So can you please recommend where this
needs to be handled Linux or TF-A?


Kind regards,
Tommaso

> 
> Gr{oetje,eeting}s,
> 
>                                                 Geert
> 
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                                             -- Linus Torvalds
