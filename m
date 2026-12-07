Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637853;
	b=mwdS6HbXuB6fUPF/xH7hoak6A9zUzCOYqxp1rZT+0gav41frldSPzSdCU6cY/WCNklEV
	 QAQVqRSy1HpX061dU4epwsr1//3rxE+UjZw0kohIE4lndLCy+WcgMHB25dXwvIwoaiPec
	 s6IYJxvHPafRSsJKhR0z/qns39iElwrqnb0kLkhvGK4uNykzurvvz+wtvNXo390DkQnm2
	 AknghhOktjtL+iLc/TiP34fRUGw6fNLLyA6QOc4KKF+7n9/1dgiOssfSY2IdEhthXY7ea
	 f+BGpNETVh0H+uvrDUFXJercgIfOG4Tm/ZkqSKMBXpT1K1ts9WTUR/9uO+eoMUrbF4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=eVryGZShA7O1Av1ILDf24DDbOGSlvmTi62VChjc8VQs=;
	b=lNMpxB86frbC/rtRnxKC3ma0EP7iZeeu/Pj7OPTw0NDQNsQ3x0W/PHnNDUKLE0GyVaI/
	 S3KCHW/ZzOHGMa8XZ3cudksTTMCBufhNXwvkSBgy9Bnd89JKC9FBIx2QFRps+qluDvztN
	 YBY6zkW5tvVK6UX0jPyu5ozAuvZHwlq+CFhue/c1bq8qGw2y6uJMqfBb3YCTVuWWomW+L
	 07lwsOE/fx5rSN9L3ENjwI5yqTDObQk5wgcIRHwdZs90/CbgOWoBUwl6je4tQ0woaKNm9
	 dLlzmpxaTWwJxvLvtJqrbApUOp5gqx6Qpg6nBGOzER1kSu8srL0AgiOqP29fyncfkiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YvUkAd+v;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=KesTFH2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C41606A31D;
	Mon,  7 Dec 2026 10:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YvUkAd+v;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=KesTFH2T
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B78uDmg4071359;
	Mon, 7 Dec 2026 04:03:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=eVryGZShA7O1Av1ILD
	f24DDbOGSlvmTi62VChjc8VQs=; b=YvUkAd+vHwMatRcCMRNnZfCbg4do9Rzgdo
	hzK+HrEtSkR7C/NSAVoySSAA7X2/oSBLTOcNSX/Zj900DBZCdAnfE0VWfrpRg065
	rVo+90I5t4N6S0cLE+2fNfeAZUt8/NtJYIWQmNwszp7N04XpVn6+gMRewVBTnXKG
	18b4GAPNECHm5hLKOSuaH4+JKPHg8KvI9AYzlQRcN+y4VfjKPMhJq1eNBZRooFyY
	44CpMMsDhqUkXU+6N9iRbrgBnfgNJNSSM9EDDqmyX/nMWOFpFOYrJmCPsNblu19N
	oTluNC3QdvFYIm5O5fHu2pY7+yo75glPDWWydFaWDIYIUmogp0xg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023138.outbound.protection.outlook.com [40.93.196.138])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1t2sh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 04:03:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ygEsEJ86+15FOsxWQWhnUtmxI1GkYEVXyDt9QlQXm2BPysxbEmqVHw56wFwwx15olQe31sRWzaTEAa+dlC0p1tFJHO8ydQ+mX4NICICu/UP8Iw2vAFq1tr2yhojQFUxV6YZ/3MNe6NYCCJsMDCWZwRIZnP5mmDrC0rFAsYEjq8vri7Zv5q8iZhKrqRk7KAs0xCiiuj8BgPNVdEL9LEpJuXeXhkBGSLSuI8Oj2CvhPaHuOef3gBagR5A5I/hFmJ69a2TQm3+cZ0/mzv2GuzKkcIDOTk1iNCuuCCMK7gHrg/PpFIcB6XB/moaBT4eFINBFAazLnwcGtMAkAsnvcegS6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eVryGZShA7O1Av1ILDf24DDbOGSlvmTi62VChjc8VQs=;
 b=g6UgoKVSarxFfM7IENPEJtwU/GOF7cWTbXwOsyAwm/jLbiiyVcTzv2a/2smLRRMs3lGc6bcWjOhNp8Eva3oTbyF2IPrgQv5FRlqwRG7TgYbck/07tIp20vM3gawja+b55fp3OaQ7oqNZ3kKG8vHYdeykJO7LRdnEKrJPFVShbZwlKcXL4NlubkwAwa0GS5v6nf/Rr4z3w+UcGKD/sei3+ZnZrjJL2VKXuAw/OesaI5NYPCDeQFax6QZxRHNyw6cg25wy2zoO+KEmrlb87FXXYG5dZkNKggG6+EgESCfiTk2w9NFQPtcFP2azV1Htn6kwP81lpo1RitLjHSb/CGNjEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=bootlin.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eVryGZShA7O1Av1ILDf24DDbOGSlvmTi62VChjc8VQs=;
 b=KesTFH2T3+bKJvMY2VW5Pp9BO7eoUUYzROzT7zznpEFjzkjrNn3ovKqyf+0Rv2v8eyKHN4ecwlrdnuuT/HXIaxUsZZMnnInmXk0cm28niJrlTsv2nRwqtTsYiMCBFO2B2E3JRyU2TZe6MKxd3svHduOhNGrBHmUYnVp8rMeRteA=
Received: from MN0PR04CA0022.namprd04.prod.outlook.com (2603:10b6:208:52d::21)
 by DS2PR19MB9128.namprd19.prod.outlook.com (2603:10b6:8:2b5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:03:24 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:208:52d:cafe::6e) by MN0PR04CA0022.outlook.office365.com
 (2603:10b6:208:52d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:03:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 10:03:23 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 32E7D406540;
	Mon,  7 Dec 2026 10:03:22 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0C48882255C;
	Mon,  7 Dec 2026 10:03:22 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:03:20 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>,
        Linus Walleij <linusw@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>,
        Heiko Stuebner <heiko@sntech.de>,
        Herve Codina <herve.codina@bootlin.com>,
        Christophe Leroy <chleroy@kernel.org>,
        David Rhodes <david.rhodes@cirrus.com>,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        Nikita Shubin <nikita.shubin@maquefel.me>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/12] pinctrl: madera: Fix firmware node reference count
 underflow
Message-ID: <axaEaM0NdZLSk7Ia@opensource.cirrus.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-7-8589cbd35fb2@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-7-8589cbd35fb2@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|DS2PR19MB9128:EE_
X-MS-Office365-Filtering-Correlation-Id: fb94171c-c4ae-4779-2c3e-08df54495442
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|61400799027|36860700016|23010399003|11063799006|4143699003|261009223027099003|16102099003|22082099003|18002099003|56012099006|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JCTB9nwzzoHxhEtvC/OIiN3fzs4xLSD+aOb/fnVEc0kmIl0xJ5AgbssZ9pzhnEkjecAF+Zly4+A1NdVG1VzRhd0GCQa8DY4001/y1SxPYAGkNeJ3dZM8BTq5dLXTmJuO3weoMxrbcTmBVTi5gEZ/1DmwfwW8E4N4UFxLqP9qzdxBfPqAkjYLYbxyYQro+ZG6sExB0pr2KPe5pwS9AKFE1ybukhyeMEYdMm/AXvYokxD+GLjfIPqoSXRj2JNTnugXl+qdLv0mRiBHawHFhUuuj/qwFvGTxWrLKdrW+NvZrGw1h53Njv1kinXJsR1DElmeXoRnZrvb8rCTzC9NZQfBciwdo88qoQOxuUKgSUcTg+y069ampCT8vpsJ8FORBd1hGbaYa/CY+kZgC/MsYxaq+aRRgoEOUWwFOVMjU9L6PoSScekVKuYwsD3+xX4L5PH+e8QRp0UljNtvjKs3/Y1LKFbca3G2tl6+UuLVpC+F8HTpm9F9XpBBDXIiE4mN5ajZP49V8aCOAloBam+nDXAF/KLYFKmTSrjbebXDii/oW2IAb/QQ2p+U/xUfalZHsuBTrdGYkwvuxTDd6EUbwI9WwyWnVf8SjvnTZbze9jg8YsXO8dclAcWUJs51LTvgJJyiMRgpjlF4B3QX60xqdPIq8q3sVyO5FRtjPZpXZt4KkZIrpvQ0eh6orXVQ/lUt0RR5e+nt+VbzXP75JDh3fwHFug==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(61400799027)(36860700016)(23010399003)(11063799006)(4143699003)(261009223027099003)(16102099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vxePVPDsUDuvdFB87HwjMU9wm8EDFA06QPC93/AKiVZXcqwKtJpY3+S9m4eDTw+xEvjDCAA1UBY3AqCZXzDBjrOgBdpj95HG5CvufTiifZXXFUUMQltkOJxoT0l9VYfqJX6iMKr7OuFXeimrL+e7wMvvHTwpY4oj69oNiz95tIf1K+922vUD+I81g7UuOoxPEIy1rQulRwJOtGbqiotP70YKvB/4PL091askkqnvzhdfwXozCqNrg3yevEGsNM6CGbx51Sz79ZMHIi/yHvCzA4gtcZ34tvPdWwF/tzxhfmNPBkimeSFQoUf2rXlUuCDhXn7VyweXFk5RcLBAr5OeZqWuotcf5iHnP8VCNheJeT8+ThfPKj/7UZ7yOtWgVa0M9B2LV1TuAlrhbDDwYU8ARBhw1jOhN8AdjnAuqxhQ3VqeMHemmEdPrgH41AR4EJRw
X-Exchange-RoutingPolicyChecked:
	RLui98yAbqF7rcFASs5kBAatpC4k1wNg8bH9QO6ByKu65U/jvelMkofa467giJtB4t4sBCjOpJvtt9z5vzUDdoUVlJceS4ffmVP4o6FHUBp6NA9CY0econToGzQU6T/j8i5Zi20KufcfhPNdOKvldeD2/y9N337ttaQdd2VrIPbc4QqlRhLDGixEwLP7P4S09Awx57fGsqyWk0a03SbCpeSx0x14yads0wZOH78WOydsz5TKxoS1ILuuVWwsgWdqNTDV9bcetus4nHbvFZPA7NM+hwj6j69sCE5fDeBwMkr4Sweo+ZjXR3SylByUYJo+GnrKr9fGOR56Gjs1BVOqBQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:03:23.0735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb94171c-c4ae-4779-2c3e-08df54495442
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB9128
X-Proofpoint-GUID: UJEx--N4pQegzrwP1Zj0Ia3j4e6kZPtj
X-Proofpoint-ORIG-GUID: UJEx--N4pQegzrwP1Zj0Ia3j4e6kZPtj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX1fscbaXF94nT
 Sa2dJ7RwFECexKS8+cDiUn/OdRgxtPX75VrYRv2a9ZeM6q/hoZMCD3lZSiNQjRX0ZsBFwfTFoXA
 dYESou+gET/PbqPPO3Z9orrHUaZLy3U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX348UVhsMHLbf
 a4GZuNUYCKstuCr2Wa07U1FJ3BAgNo4Znb59JqOE8SVI9/idtxK5l7Qnn3pkDlh3Tgs6pvKBmMd
 aoOaPN6iHGLzEIsMgIKJmlpABEG2nAMgM1z4oHp8v4HObtmC9e7AWzlyKOpPZ5WLCqgQsNUbHt5
 Bn0qfTmU/y0Ugu4I8YXfBv46jG4EpzUUmICH93xMZiE3/JZycYskdJ94AhT97tXTXCFMcC7EgH+
 yc0U8/ZfZGiZQJ6kByxH/bLJjtaSMV6VZqRIG9Yr2ApOTbnLphph+4CQVlzPl7yFbL6XTHm++2W
 2wVmPlo2jmihWRTk+D+EaWDPw3XmemY+YQLkb1ErI6uKSamctcKPxm94cRwQUgGZU6dTZwSi6sG
 1n1Y7P74N6322IHvz1/GSww/yJOSgvfy3hMPJCdyKR5jshKId3dSy/m/9N/ZgX3Os7ADVJ7Buyq
 gzKMwGAZ8P3SadmbXXA==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b168470 cx=c_pps
 a=LTDvKTvnmzKa6KpkIGqB2A==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=b0nBRVB2MPzucDLAcxUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Fri, Dec 04, 2026 at 10:38:35PM -0800, Dmitry Torokhov wrote:
> madera_pin_probe() attaches the parent MFD device's firmware node to the
> child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() calls
> device_remove_software_node() and fwnode_handle_put(), underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Drop device_set_node() and pass the parent device's firmware node
> directly via pinctrl_desc.fwnode instead of mutating the registered
> platform device during probe.
> 
> Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
> Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
