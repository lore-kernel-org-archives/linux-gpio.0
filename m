Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032862;
	b=EP5p5BzlcnolGZVbN/rM/Pz1gspfJhbHVSHwhO5ZEGaX9PW24odiakkQG+KGj6en+iiX
	 sb0ZqsgS1aGAyeQRqlsQfj3nYlj5ruPAxMPwPtmw/WfkAJqtASiDYzFG6BxP+JsebIhu/
	 MWNuc86e2sdd09biWMkldM684UYnjz11DKEfRZ63EeGD7/AOMi3cRqAFCw/ILoU9GB35K
	 sYZRXTJSZTB2Kj+zsvEUaDNqcHitGSVE9Y3PjXrgrE31Hd6pPTiY6MYQXtL85HOERvppV
	 QYIBVq7G6pmKXVA6CRu8qXy1am56qoCq7EAqHrbI6Syx4CTBEWdqnmxUYYErJ8/QN+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032862;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=yNUanbTztaewNMN/ze0/ODVvNagBRnJFocvN5+2HTOs=;
	b=nisy4nf1/WnaXU7o6r8bou4NS6rmjYLeZXPRy4QPqcX8U1Dc1t7XLsqaHlUv+S9rNX+O
	 4yZN5ZjXQ2BSaQTJo4ObDbluhoOSpXikzfdKxPXxC4S+CgrZfuuPHGkTkonk7JuHoUPob
	 J/MOKksimY9SIPIOZLuDrnMTNoQoidWGA4nejQAc1wLr1Uz4NuRxnJtEMBVQvBv8Zc4Qb
	 vpc1OMqCfqteyJgshoYF/a3HFnv0Fr/UzdGFw8HZcDs2EBwf0BfXBImRPLHMm5FpJ7XhC
	 HaSb2fmA7tf9PB/Vj1C0+2a72Ues5hDxfiw83XCbrEWRm0kZkqDUGiO77+0Zu9QhJAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Qb3IBPg4;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qkTOnlqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B05606A31C;
	Mon, 30 Nov 2026 10:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B05606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Qb3IBPg4;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qkTOnlqH
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7qlWK394389;
	Mon, 30 Nov 2026 04:00:07 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=yNUanbTztaewNMN/ze
	0/ODVvNagBRnJFocvN5+2HTOs=; b=Qb3IBPg4Y8lukvdoY5epMfxEctgvUs6pVo
	lt9bwntPOQ4uWYprFkDsc0lhE+2MFJeAeE9Ipu4hpG4xRSdL4sA2qBXRJW6iJu29
	iaixsPcuDFKS9MmnB7B/HVrtd5/rhR75+W1//qCJPm9GEOT+IRjicUf+SyvV3e1+
	OOZPyMfigdIM35k3eL5NawZTY5zy39pCsJ0VzZnkVNR+w7/mkCJTDMR99mJBT5oX
	Yh14IJIBexxOyk3xmOacflMx85YuCqp3VPUSDFcR/cagoC+/57cUF1AhlUdMCFkj
	x1ST5GJRiZu4IuJSx8TuKH9aCN/1yUWKnGYdUFZ5BeTgIckZu+9A==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023104.outbound.protection.outlook.com [40.107.201.104])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8csvxk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 04:00:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQK/OuzSPrNwCwC5C59WRd76OIgkkuTW5Hlime6geuhDimY4bS0S9oNPpUVcVWElsGU2nJmsmjU06zvyGHo9onCES6szADIdkwCIyn4IWPk+5Apzy5hTIvLXB9EX8sdhRiaN7E1UiJz0fKj9RQU+jIKepS+ME9JZaG332ZkDpYg04KfYBHT1fP9GfPx0OEfIf6kJfPiGxat2RV6hNNe0hiFWF+Yq427vRNOboA3MEe+ZQpIrcL0d/yOcp+Ze+Z3JDv1OiqZDW13BZukJFYEugYJARhIMlweI5C7RfNJClcv2q1VEfwQN3yRG1uMvYg+Oxm/Ur7batHnrVAU3s3F4jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yNUanbTztaewNMN/ze0/ODVvNagBRnJFocvN5+2HTOs=;
 b=yxbBXzXCopPkEE/3P9Yfuh3Z9WKKUhFkMVV74OBFYyEnJD3TBjCWF9Acvi6CIE6IUxsTpK+eHiL9XXO4q2zsXNBYwe2+AdOH34ny86IMUpdpE1OKBso98gPCfulIhFKMwwLMQ+eOoIHt9GAP18lflM0UqZz9Y60aQPlRFsb/KBuE2JNYnz50wVbsB9CK6vyF4NsSwUFEAN3TV10O5YRXym6gZ8NMB7EZ5aN1DA5Qu4lLeBRA1Hm1XE8ZJ+QeQ7gAPOKuH2GutZeBEPvPHa7aWzapkVe1iPzH52+77FPPC69R3V+COiQ6BUDNaNxi/SDOIvdME8aRu8SkZJbogyH6BQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yNUanbTztaewNMN/ze0/ODVvNagBRnJFocvN5+2HTOs=;
 b=qkTOnlqHXGz61uyIgqoouflxbMC/PA+glpX0gEFExXDoq/vM0yayw5EbhDE4gGaXoteqlGjDi2B9U3ZwI1VfCsFc6RNUetH+lBSt2Mnm9KnjPSw389s2NfNS3r32DpPukr36Z3fmfSBsiIP1x6HMLZkyUiDbHrQOfUipMMi8+jQ=
Received: from BL1PR13CA0302.namprd13.prod.outlook.com (2603:10b6:208:2c1::7)
 by DS3PR19MB9438.namprd19.prod.outlook.com (2603:10b6:8:2db::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:57:12 +0000
Received: from BN1PEPF00018072.namprd04.prod.outlook.com
 (2603:10b6:208:2c1:cafe::a2) by BL1PR13CA0302.outlook.office365.com
 (2603:10b6:208:2c1::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Mon, 30
 Nov 2026 09:57:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN1PEPF00018072.mail.protection.outlook.com (10.167.245.200) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 09:57:11 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 69596406540;
	Mon, 30 Nov 2026 09:57:10 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 4531982024C;
	Mon, 30 Nov 2026 09:57:10 +0000 (UTC)
Date: Mon, 30 Nov 2026 09:57:09 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Linus Walleij <linusw@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: cs42l43: fail probe if runtime PM setup fails
Message-ID: <aw1Idd60QCfYvd4M@opensource.cirrus.com>
References: <tencent_99826EAE931660C42F52657EFD51112EA406@qq.com>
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
In-Reply-To: <tencent_99826EAE931660C42F52657EFD51112EA406@qq.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018072:EE_|DS3PR19MB9438:EE_
X-MS-Office365-Filtering-Correlation-Id: 195d29c8-243c-4033-0240-08df4ec84dc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|61400799027|23010399003|11063799006|261009223027099003|18002099003|16102099003|22082099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	h48LsIaHCEzkgBGQvNmHBe3AKTNssLS2Kk3yYNd9nErIN+SUIPl09ztH22OpxadfXcnk/1Q6qRNU276l3GubY4TdRvhUnm9XnNgx3Z+fwgelzSaZpUydRmVoiAZXOIXs7v0xo/DsMIxjcBVWgdzfQUXREwgBmcdgZfjU1dIAwoRZ/OmkdEmoI9ef4ZJZPL1NYiQUYVkEtRs95CkxmwuM7dLTxRM2TMgRl+1X4+ipmIO/YDZzRsAxVHbIUZ7l4vEpuMQgBNyQwf/fP6N70uEmnUvII9lPqwqMxjvy3aarspjFHnVNCkCn1RtWu7l1lqYD20juuYdFaJXPagOdympbb8jom6G+CRI643HNsr1ciM43OgZy95/oeFTZYxQMKZbyw+WXKRUwKiBib2vb4B2yDibByWs5NPzvBuQuGywB1LCCU7CoXrmdvCZScW4bbKgJO8zGa52wdQrO4rc1+kIoG6LPja1+9oG2r53srLi2BfbMoeLL9z8Nyul8w1B471jt1puQf/CEy3Y444jTcFa4dnLle8cA2brwFGZwORLvZRlYDEm7WoR9SMv8wBJoqDzdf+9pbZ+a0xNR8AGmEfiiTt2WXRA+wri9Wveo2G++IFHD1zss1f1VEref4YBgAZqDzNkZF8wULll4tO3BZzdt14zcZVDjnKN9Hh03T3mWCRLXpzInSr6Fy27Mc8cUMaGGNMJBlvQ4o3ZkzuRgqmRy0w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(61400799027)(23010399003)(11063799006)(261009223027099003)(18002099003)(16102099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LUPmNLg4A+p4HUF7I4dEg/cUAuvHCE+jBXp814XaDicTZMiUxzYez02wtqcx2GTlBOU51HpVesem6IdzdU9jknwMR43zJF3TnvULZPwGGDnyuGuH+Arw5SBhNzyezJKbxSxJ35AAE9ABMnADqqM61IeSGQSiJgX32SBrMrCUoUhDaJscoz20iqu85AzxUhZF+JxmPieiSsUsiYrU46Ao31B2npbYE89tyVZ1x9w+n0DcBAi9IRpZ1O16WnvQd/GEwcKunEKLPvLwvbrrEh8NJwuTY/EngN1sPMRhYbS2prwTuv2uujDw2i/G9bZnsXx0tZXMoYZcf+3oR373TuGtsPLwDVT2I2DYTKTN53vrM2dBP2LLG6BzYySS7N+MD2oTfxvmjwD7/XPvhDWFzloTMpi4/bZQNCykupKu02ScoMzVQh20ZxUzd4qKcQUoOik4
X-Exchange-RoutingPolicyChecked:
	mkSIL4uej3sfUBR1tvEa4WD5KERQ2PC5XDb5X/Pxp4zSbq27Ni9UDd44bLCkhN2k3U83z0sfQa/+TtJMUaDxN6PSUA/KfY2x7KdwUENrmiboe42upvWdkx7TxyPOFHvZ4bU+fdPFFGH87j87gEEowIByf7FinhCRK5/VJTUoaO5ziqMqa2yKMoWO1GLyWukBLTm9YZZP1mcCMuhXX3S9VwKNi940oMjmPA3Acjz4isWFky9xIJ+Mj7+2NhWUHmx2QVUt9Qu6Va1fCXOEb0QGMHbsmAh9yu9y+5g3E3pswQ1I0tR19DLyEIN7f9+xpYRbEIspbsZS2yVoPk27eHtKTg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:57:11.3213
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 195d29c8-243c-4033-0240-08df4ec84dc9
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN1PEPF00018072.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR19MB9438
X-Proofpoint-ORIG-GUID: DiQvAr9JklGH7--pewZ2EZ7aT1xSIkeH
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d4927 cx=c_pps
 a=0aASrZ1Sr5nz2ag1/hSaPw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=dZbOZ2KzAAAA:8 a=nOGAMDcJBG_jDd9lw9IA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX2ROnDmzcoiiD
 ZYcDCAb9MkTAXW1kFumRlp8eZIa3YMFmoFFbNCzP8r4v7mTEHwskLTdY8m1GnpMi/fSOmQms0V0
 8n9ewnCHfcMINN0+gr9crGlr2xOJAcw=
X-Proofpoint-GUID: DiQvAr9JklGH7--pewZ2EZ7aT1xSIkeH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3MbP/6WGBY3g
 2bc+llXxUY86OMB2dI4u85dBgAMoeo+x4PjscrpKEuQwIRHj+pHb4TqvzzDy3zBa5Ch8BLsEixL
 uqoELH95tVgr5FhXFUS6xZwZd13nmTzLRZbXdjNgfH5X+reDYiSLYcFi0UV8UUPdLGHebqL+RPx
 MOYCmGHgRriNb8Svgr+A77adEzDrOWQ3/YlVlrthxMUWyya5SrspuR6ZG+u02AYQCghnm9jOk25
 D8sSvEQfrZybeGacj7+JIlGiuANagnUQ/qInAfhSgyodNTKTbjozDUc3Pzta7iP8gSUotXkkGyk
 ROk38YiNO043Ywh3O4cbHk0oCq/ZH2UxDUeDnqx9ZM/gc6A7RBRpzJFPYt6RsA8BAVqnorTk5uR
 AVSxJs2qEGb6oPnf1POuJeZiv0XNPOK9D3W6pS+TTpexyQTz7p/wwTC13iWazjBD64Uk35Jjq1g
 N7ODuQrbtyPkWNGHkOQ==
X-Proofpoint-Spam-Reason: safe

On Sun, Nov 29, 2026 at 05:44:22PM +0400, Jiawen Liu wrote:
> cs42l43_pin_probe() ignored a failure from devm_pm_runtime_enable(). The
> helper rolls runtime PM back when action registration fails, but the
> probe could still register pinctrl and GPIO providers that require
> runtime resume for hardware access.
> 
> Propagate the setup error before requesting runtime idle and registering
> either provider.
> 
> Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
> index a1c839b355578..71fc493de83e2 100644
> --- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
> +++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
> @@ -585,7 +585,10 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
>  
>  	device_set_node(priv->dev, fwnode);
>  
> -	devm_pm_runtime_enable(priv->dev);
> +	ret = devm_pm_runtime_enable(priv->dev);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "Failed to enable runtime PM\n");

devm_pm_runtime_enable can only fail with -ENOMEM so we should
probably drop the error message and just return the error.

Otherwise, looks good.

Thanks,
Charles

>  	pm_runtime_idle(priv->dev);
>  
>  	pctldev = devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
> -- 
> 2.34.1
> 
> 
