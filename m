Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257093;
	b=TWs0zlGO9Kahdch3lQlNmgbZ/oj6Lg4eKziJ033cQrB7ZCzMb+U9CdB05luMY+1p/2E2
	 EGQrTeOB8KFfIXzCE5Y8aXQkeaqnhz2oaflZqes6a4TSeSoF5Vv6K3rZJ2D4XIdgi9zGW
	 sDCH3PEB4OMYWlOvcNQ6KP1VPPkR22DIpAYLoks9AQD5kDj2DGyK+97qoDDQSYs2y5w0J
	 oPa0faTWvxGorr4nh8o+bqj+vtgkccZCmogUZMOSYxw6mwprbxVsZS+wnodHdnQpSlrMH
	 FqvT98eU5s8iLVi8P5AunX/7+5gKNofgoxrA4Ves4BLW7DLbTCsJ8J+KQCO9iCJbSJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257093;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=mZuU+qcjKzaNn6bjp7ZvQqqKkDvHYqbwqWilTLvYmxg=;
	b=Xxv6+IGAa5k+5lo+kq7TANibP/cGhoEGX8XT7ozedggsJgh2vdatutNJixEehPG9/4+8
	 YZ+G4qJdYGT+0TGLc70CT4bTUHGFe/5JqnXgsM4p43HexsHmb2KDgil3CRuIxlUIoXIon
	 meoaakEIRS2AgjL31u9KOQDOFP1GAmRskNokM2Dsb7qLn109014zTDsIolsK2okg/jNau
	 5DqJHsXGzUi/Gvce5a7C7Zi5OnmMuikr+UBZfWG0CFgWh9l3tzFvSme0/sMzsJ7Sfinvm
	 oXIxyupvJz81H6sC8832x/zfnYlq3pJ2q9mWZ0sPV8kPT/w76ullA6FLwAHOYQl5F2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Os8DPwmj;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=npzPCYct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF14606A31D;
	Mon, 14 Dec 2026 14:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Os8DPwmj;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=npzPCYct
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBul7t679321;
	Mon, 14 Dec 2026 08:04:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=mZuU+qcjKzaNn6bjp7
	ZvQqqKkDvHYqbwqWilTLvYmxg=; b=Os8DPwmjfpL+IihovOPfGEfq8AlPtv3Ubm
	zBTAtVG/vlkkr3Nj9iaEAPk8Ywhm2+zTOnVBA7sK1h2gOxcAK9DGSuYLaniJrw/U
	nuZKSI4NF5ICerLSRaLjeBWvety7hlJu8ufGCuEvmXEOvH00WDXSl6a3lWWLhS1+
	rYDUpng0ZfXStXyscp8OSIHGqL9KzGzuWA4SjDBqKaNSWfRxhTm+j3WviBcMUBYR
	Dv0kWoOi+b+JAge0yFoSV8pIdLI4a0FVRQfVCObO65VYPqsz35tQY0DVsWN3Hfgx
	rjU2DfWSz3bFy6FtMFp+LGIqgWS9FBxSE4q1TKfOM/qFRq4u1u8Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022120.outbound.protection.outlook.com [52.101.53.120])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j1fhu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:04:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MesRjYYJtRA/lgroI4wLiVwGr9TzcAGrPVGYL49QSEzCMQ1q/0LH1Axaq6HOSdncnt6dc4HX8prsAHemjInM/V97CjEfrcxyLBZ/azuHhv1Wuy/0AT95T4nKEH3QitEK9zyX82qJNaz0nbuaaDkfLyqgeyiCPlDey1Tfkbv8jzYY11gtEQU9kR8yzjBBJGm8xd2hfJyBC69np13KMuVT7dyPmfDMsVJmWyDomGYbMU8VmpHNdm+ZjEog2T7GIauk35RdchNpdPJyxIoUwcbQ4ISZ0Bb2HIOf7aSZ4CzkejkD18N3sMnkY8yeXPx8Tn+c2bDUBu1f/7WIGBQQ1JKX3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZuU+qcjKzaNn6bjp7ZvQqqKkDvHYqbwqWilTLvYmxg=;
 b=DPBMmtIe6hZ9kUlZsQrB0I6nP9jvoRikZbxxZ8V411PJVjhuWC6dCGU5hcecEWdwpKNp9FG0fCv9F8y9iKjSPWdDY8WHi00JcKjJgt4WRruD/5hVLZ2UYBe1bwxC6DyjcdznrQVxbNRTTqIYGLZBVTt19/DtpIV7Wc28B8ddTfONj15B4aov4wOYB3KdbtZvllqCSOD1KSr8wF/ppcVXA2/lCJ3uIzHWnEME9M8OtM3pBoXzDJB67MQdScJ0w0dNScOe/FoX50A7xrSD7MNrS19L136XjVNlAiCxfO/AyOiIzEgaydvpgtHR1jG5Rqs0/za4KO+A6SHwZK1wWq4Gjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZuU+qcjKzaNn6bjp7ZvQqqKkDvHYqbwqWilTLvYmxg=;
 b=npzPCYctcbtY2hT4jEFRKdGaa9i91sGS5o4PMeIm/YKZ2ygmZtOAZ+czlgU+fq1LwO8cAWsUEWPnqIzEOQU30kpGJemTX/7sy7jnOlp4N9RRGoEsLUGcMULNdeBz2fOP/lXqz5YPx+f7VeaGjvvVuPVXPcoyewNoWuvGaN2MS5Q=
Received: from CH5P221CA0018.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::13)
 by CY5PR19MB6446.namprd19.prod.outlook.com (2603:10b6:930:3e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 14:04:30 +0000
Received: from CH2PEPF000166C5.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::6b) by CH5P221CA0018.outlook.office365.com
 (2603:10b6:610:1f2::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 14:04:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF000166C5.mail.protection.outlook.com (10.167.244.235) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 14:04:28 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 9DC21406554;
	Mon, 14 Dec 2026 14:04:27 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7BCED820273;
	Mon, 14 Dec 2026 14:04:27 +0000 (UTC)
Date: Mon, 14 Dec 2026 14:04:26 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
        elena.popa@nxp.com, cosmin.stoica@nxp.com,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO
 .get/.direction_input callbacks
Message-ID: <ax/3ap/R+Vg7dzO7@opensource.cirrus.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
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
In-Reply-To: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C5:EE_|CY5PR19MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: e9a48832-3034-4a0d-cc25-08df59eb2b76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|61400799027|82310400026|22082099003|18002099003|16102099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	uhj9AjFfXG0o+3DzZg0jNBVT36LPw/NBvMqtqO2FjMmdRAC4IV+DVx5Xolj1OgkvQ4WzPlBUCeDhk+M1kecakvEAg1j803sVVysinIMYHKlIShsN2XeJP2slzG0rJOn/sk6A9F/dN1SFpR4lW26drzaKAhTTaHppf2MdMB2Wt2eYKW8ndzqMziLTpfkjW9SvxfSJPUtClMeWBhstDIYIrEb5xzXHQ9l4nAa9Q/52+TbVn1DRjvSv7sePI083hDClXD+2mDaK6Lqh6DlDmCxx6mqRljVv4QAgUKTH/wKAiIJlpZbnRQRwtkwjD1Yx53dUXKAGBp2uUvqOSCEPt69ezG3Jhu4n14vUSqoqXAZWHUXxGzkzHSjCnwJU6xBozlfbm+QNkCEylJT7XIXEbjOi4cBB1s9oC581kLj63yE+ANejAlPC21djUsIhHJOsxqkb5tqhZRvcGapbKcWm53YjX6XVIykDiqJp/ysWdf1sEmOpgfl0elVSfUOkcqqATrgxrQO5U5zIIOfblnBpL4vk6x8GnG25mYGjWhmTM7hrcspBJnn8rZFW9gyZ+94HRY48RSC319Dehs/3xa+N7AWtUD5ziWFcJoGIqnIeX/0xQ3r/cUgNgjXaiUrnoH7iGWr7WglLZQJ+EIS7QaIADvIjD3PF9BVAfZ0BGHqiweL1MNyq57Z3JzhSHDapBBoop9PySoFTZlpCK1IwBsy0cNwp4Q==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(61400799027)(82310400026)(22082099003)(18002099003)(16102099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UAdRJMfEs4T5gQ3rP+kTBekxW2/w2sZE7FlzP13U5ZoSDC2PEaPM9XG3mjqI/LKXFPbu1o/QlSCnngGyD9zTMd7yKKeDZ16WG0EqzGWLAzCgyrAmb5/3SyQ0HqoFd+0AuvYzIcXux1RSFT7CfivbyHD2eoCBK7NV8nnjBg93CS9waM5P+fT4G+yFRIs38MGkFMxEJtUk4vhqmqZD3b2wrZFJB90sTMqvcT27PtpAUPwijcNeUBTUMC2gPLU3RBQDre86nljCJanhIpMGkizVdGo8t6bsRcWiTivanEPOZmqEGN3EAhiHg3SdS2nnNs+yf5ofJGzEiE7sTX3IzwIqkMnpBnXuSk1AzqLqXJi1ZFNxZX2uwRLXwxbyOGy7sa5pjCVBkj1WsPoeEzKRmSd7WxZRlN0ad8o8MLRuN/eENWJHLCAC9ktDmqE20h7NDMxd
X-Exchange-RoutingPolicyChecked:
	YDSVOaWDfu7KrL1RyYTVQL3Ax1lSpM45a/Vc9BTPEaTF0buiSKyNXf9ZOTk7EsGpw1tSJ02XOA3QXO0TZjs6VPR8ddEFtXP3qA6t1SnRoi8gLJX/qnoM+d1JtEW0l3bz+dm/SElqtWyaPxxqO8svfkwQFP0WRPSgxAQf8PO61x3h6vsz39NyIj0pCgEgHR/Mt4j21fxRRfIuwcXvbqJnjPvyK1IRHRiAf6PKIfO5F1JxY3HDVslwMj7U4nCQPAdy+Ap177VSB1eg7ciI0RweRgmvpyKuwSTJmy8TDVErnqPOMR4p4uS0Cdut7Ehu8IEvsQjWNjssF4iJ7qvFPFIrjw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:04:28.7470
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9a48832-3034-4a0d-cc25-08df59eb2b76
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF000166C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR19MB6446
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX+VnzQEQqYe0w
 GBv3KDP4nCaruO1b7Dtqx+hKZG9BKiwlZsFNLCKIdl8uS+CaVJHVnAZ1Cey5Z3o01nKBWyCyX8W
 F4T2kHUdjee9hX5x1+g/QmaRVpQYiLo=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b1ff772 cx=c_pps
 a=bP4hnMQMufiFUZl4LljldQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=8AirrxEcAAAA:8 a=w1d2syhTAAAA:8 a=XYhpyPHbe-2yXz3IyPEA:9 a=CjuIK1q_8ugA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: qd0jf6hg7yqfTWWBxXlOG7uIHIwAl-t5
X-Proofpoint-ORIG-GUID: qd0jf6hg7yqfTWWBxXlOG7uIHIwAl-t5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX6/dWdX3dJHtb
 5jZSRQWLDesG2yA8vJcg1sMPyFkD2etOgEZjebvCfdKNv95u5hmaZXRuKxX0jEMlYzmO+lUSDzJ
 KLk53ILrkoc1DrwvkqPUV19eSAgP/jf4yCqUfHYKS6kSgQ0sCKLlDRuxiM8Cu8Zc0DroNsSx5xB
 n8YjNMHJ+V9Ml6e6+tLiPSasXfxSD7mE0jNWgRx3MuzyPDSI+sgZpY9r+JcmLLQZlCRwVOamEZz
 GvZJJlWI8rBb//3TfE0ZVDsTC/L8UiuPAnMTzmCC1hVqz5H/DfCgsGzyJeHtbMLy0pQmhUAbNL/
 yIJwNFPA9pR0Lan5zjK26tqWgTmW6PqoIWQyyOms0Bl4yCe2eymTQzYM/yX7xOSpX2HFiVvYoPo
 2MP5BxDOPjQi5L04Yi5OUBV0rPmLSBtokfeRJNNKm36GzWOMAeh5F8DmF/NVtziu+mmiHxDxD7y
 eTkEBUmmnW2kLFYNJkA==
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 10, 2026 at 03:56:26PM +0200, Laurentiu Mihalcea wrote:
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> The WM8962 codec provides two GPIO pins: GPIO5 and GPIO6, which can be
> used as inputs. Implement the GPIO .get callback to allow consumers to
> make use of them. Also implement the .direction_input callback to allow
> consumers to set the pin's GPIO function and direction to input using the
> GPIO API (instead of gpio-cfg).
> 
> One important detail to remember is that the .get callback will not
> function correctly if the input pins have debouncing enabled and DBCLK
> is not enabled. In particular, for MR-NAVQ95 where GPIO5 is used for
> headphone detection (LOW = unplugged, HIGH = plugged), what would happen
> is the get() function would always return 0 even if the headphones were
> plugged in. This would happen whenever DBCLK wasn't enabled (or, rather,
> when SYSCLK wasn't enabled since DBCLK should be enabled automatically).
> 
> We might be able to get around the aforementioned limitation by force
> enabling SYSCLK before reading the pin's state. See TODO from the code.
> 
> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
