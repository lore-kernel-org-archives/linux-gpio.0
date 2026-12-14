Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259791;
	b=eJ0MHLkFQN1jepscd9DnjgFUG7WAeCs0wFYDTOjEQDL0dy5m7QRRlpaN3np4HIloUIGh
	 x0mET4DXY+gorriNtFEhN4BeuV8I5ahf5g5Zix8/TnFDCZygkKGmmGCFuXOAMZCeqC+dE
	 enuUu8CvZGsfrUdSkApi8cJW8lDINyk3iAx74Blgmytj4f/H7AkNQa4zRgRSf0ohXo2wL
	 KZzYTbz4MXAT6makkokWCcvb+/YhyQQZxXfw2x6WG/TK65aLJHZsXvjyJi2UQiNYV/Prt
	 /uwXzJuxgjrqfn0q99Fm7GCAYXx1yNQl1b28A6jg14yZWKGrPVv82pTo8DwinrQQBYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259791;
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
	bh=Btbk8KcXcuKKXTP4uO8BOlLjgsPRVoCrMI321yD+9D4=;
	b=bDwlZFgNaT9KzxyZ4q9n8LEVtaqdXIeIK9K0xcrWRT/ziNrpzXp612osDwArE78wbime
	 T9LcyDMZpK2bP+sEw7M0/pwlwxykEgRupUo17pJ6P8gvHmELJ2sy7WIq33ZcDfyohxuoh
	 CBvrid4qg6Zps6dR9L4hAJRYRIvPGWxFILEJC8mD7O4D25+jpsWAzOQ+SGHZDxt4duesk
	 lWggbu2owS7OXUBzRY5ad9eCy1TVn8xTpkqocCwwMXoJpCf6vlocOCjNUKp6+ZT7yx4Kq
	 YTRustNKcaOMBWYAUIolqHh+8/e9cfQVk0eQm2RCaowW6gWVM2Nt0nyFjujvjiIRNiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=VKiDBagR;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=k1+MwkGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FDC6073CBE;
	Mon, 14 Dec 2026 14:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FDC6073CBE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=VKiDBagR;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=k1+MwkGu
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE4lwg901211;
	Mon, 14 Dec 2026 08:49:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=Btbk8KcXcuKKXTP4uO
	8BOlLjgsPRVoCrMI321yD+9D4=; b=VKiDBagRQqZ80wlcHlj+9dcjEAyf1Lu5G+
	ZvOYz1jQq7pHlRQsM0F8MzJZ8OxhcmeDc1FYCRmxgkiudJRk9fBXDC9s1YSMvvqG
	31+7/mspJeAbMbi8Hh4oabqWg/dJwYCS8SLShDQX8BpwclXPONysi26YlEOsq40b
	ZFMAs3IGLrT9RyLQiUyCqGA4CY1wb02fI8Aq5hqHVeDOVlfMR+5ZRnD8B2ekAM34
	hqWsOI+ZT0siqv6LMy+TpuWYakjkp2JowkxVacz3xB/qhCK3O+FVHzhyD1LCvtMD
	Q+ZyB4xVSg7rJVes2cmD4EEKmmDgHGJECv9YjVfE8hCMc0Lk/Wpw==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022112.outbound.protection.outlook.com [40.107.200.112])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j1kur-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:49:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C1p7+LRhgFNsDU/Q3wse9FMeO68UqkVCT2WtaefE82Ps2g7jyShrWKz91vIiCXAXwrNAfvntcJU10PqzI3B2vYUso4+cS81vINQm8FEsEJWB+1Sy5MWLtiyZZqkXTlqkePV3cEYR3sfsQY2PumzmYUCgfvIdT0OoWmDuum/Cj7/PgD9EF2tL7OdDyADd8en7svTGLq3O/mHdjvjoPv8FtXEA2ap6K+eaiSQSRMgO96WcSc1pLECVb+wIA7G22E3ZZOFWs7TARRi9teH5IbU2UWeJLe2spm5m0JLeiTF32qm0qHLu7Jl/0W0dJRK48EltMw5rPlkvQemxHTefbZdS6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Btbk8KcXcuKKXTP4uO8BOlLjgsPRVoCrMI321yD+9D4=;
 b=leuo195VYirFWTOSrePj8k0UQ+V+cgTIA7xq76iROG+Pb5pcWHztTXzBggDtJEWJPVwvha6i/H2ff94/v8M7hI/PR5Z21v69bPEGnzBZi8mR316jYCAih3rgosMPUKA5qOomBVc8pkR/4/QqnMpo704T5cG9BIyZw5aS4f+UeP8byS6J3dPB/iM6aWEqWNlHDPY3wJ8pnIdW+/Hy+ThD2Sm16ORPLdZG/gdwjqrl4ZMlrcFtsJuOz+ZGdnYxKrA855/+KuuQI01ReLfVKTg8K/XqMla6vkzCgK9DPniRQQQN0y08omM+p0H3Wfam3Vu/sJ3MHczfRa+Pvh99yApNag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Btbk8KcXcuKKXTP4uO8BOlLjgsPRVoCrMI321yD+9D4=;
 b=k1+MwkGuTC249YHWbjmX2IJmaCyIl70KjZKKR5veLpGsERixMVXuCdja7Qn4l/cLUM1v1AM9uOozszRFPI8wxxgatK80OFrll6dT7aQo4IEW9sWYKJo3yvkO7gPCF+fZKCrlSIoAXrZViZDP06kbXpCurVBvd8BKKRdlXy6JdSo=
Received: from CH3P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::35)
 by LY0PR19MB133483.namprd19.prod.outlook.com (2603:10b6:404:21d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 14:49:34 +0000
Received: from BN7PEPF00000095.namprd03.prod.outlook.com
 (2603:10b6:610:1e8:cafe::69) by CH3P220CA0007.outlook.office365.com
 (2603:10b6:610:1e8::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 14:49:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF00000095.mail.protection.outlook.com (10.167.245.73) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 14:49:33 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 40F70406554;
	Mon, 14 Dec 2026 14:49:02 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 291F5820273;
	Mon, 14 Dec 2026 14:49:02 +0000 (UTC)
Date: Mon, 14 Dec 2026 14:49:01 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
        elena.popa@nxp.com, cosmin.stoica@nxp.com,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
Message-ID: <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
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
In-Reply-To: <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000095:EE_|LY0PR19MB133483:EE_
X-MS-Office365-Filtering-Correlation-Id: e5e9a951-d1ad-4765-90bf-08df59f17759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|7416014|82310400026|22082099003|16102099003|18002099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	H4sac61iGG4KRtm1sndjLcZyeZmm4lYlE9bNRz6dxJl2psQs2Cya1zrm+gjGEbib91QzwejFOCeF+VMGHxE6gpI1M2NuSkS4HlfKYxwp/BaW0TezmJSCBgyOuGzbh8u+61eEc/UohKpS0MNlJ5MzTg0SJFC3+zzSixLCL23jP6/Cl5IQDKNkKHRKI133NeIw/YYcK03YLqe9f7RZ7mXAAlmjS+Xt6IQdEt36PSM7p0i5SorKx4vUcgcTv/PlHYR21w51Qe5164sN668jF58ARIKcV6oUVyg52sET9z6Q7sFk1V9fJVCctF+lZDSzc0wA1CxEFckl9MhJrjVvKamca3Sx3KuyLo08ubnQ//SxG59xv/Ft0bv34M1SpaGUDLWOihP28d6yIhZFj91N6LR0R8lyUQs1szT1yNKbDG+TY9mF7GpAqL+aNbN9f6t0/vKFjq1vtKDINmZZa4H7dggSVk/5MMlcYTYknQmfWi5d0utzWwKjTOpbUfjc4nw5dW35yCo/Sgjs3zsvVbqv9YTf6w1+uwZxhzTeKaRRVHed6yEvpCYlPTE8rcACv5vJFNJ7nQ9sZXLgRgz+oXrjk7XL4o8ux/W+n3clELEBg5LqgqNX5OXERYvLH7+fex0OuImpNo3hjNexbRv/55jryiM7YdMGsBCcxg774PHsipNHP60K1Qm/OBTpfv1m/ALud6fNmvj150ulLiofBrl11blFQA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(7416014)(82310400026)(22082099003)(16102099003)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mAh3yDaSOb5U0ENTNb2CUZyb13XYHR0qGswcMGy/8jM1EDEoaXqB8vki/4Df00GEq+Km2ABoWNl1qFA8ppP42HJ2XpH2AuzMpxel4Cp+Iru5JkM29J265NL/DepvC/VsI5J86AZXYWXnAZz0TUVub2YTsBFyUw7uziMplADjJlWGprAfJa1vhhLGdiOapAllU9xiMzBOhODhNhEc/s/+B/2wLsnBiPzYdhR44MvuoQAWl4KwX8N3bhL7sLKLhBDlARX/l0uatzi0FEhA5jmYSlvMNC4y3iDJOg3CXcCI5Az8K8pFJ1EIKKPrMNWR/TPXEjH+bsQSmTJopmN3wyQhS6kjH6wzKuWb3k3tj1rinlMb3M92YHH5GimK2Sdvw+BlVCH/RwRR27vPB84hfiz3HqrL/X3X4X71YKykvk0jbj3Lo0GfO1PSOsJBAtPX+JDO
X-Exchange-RoutingPolicyChecked:
	jESBYkU+kiiOmRenBkIFFMl3BflCjc8NqgM2UUbPA7WU+tm9asLnz+QM6cB8De1v+NRxMito8Jhbo0+t2zMzgXJbr5xNQniu3g8npO5EMeAart0enjLX28XcDzMm1FnqIRnCsa+m5Av3FJbvH+93w/b4aNXOxFYh5xJRoUoO0VA/c4bVl1TTkyXk7uuJ6QJZfH8+x9FbfyurXmvn6MfoH91fcnfryaZyrKg6Otygzdl1hXn1epSlhfVYJ4qbADKc36AKWgk1aNFKkYl4pKZ47AIexy9WMD/oSVf7KjCxPgr70cmKi2ctQSRzTDkDv9J+9EAf7Eki113F9zn6sg4Anw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:49:33.2113
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5e9a951-d1ad-4765-90bf-08df59f17759
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF00000095.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR19MB133483
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9h5K5eJe47Yu
 nN5y0kAJLMNrIWTvA6CCsd5of2w8vtD0mjCGOUEyHbUVOtDWBjeIUzOyCoTeNmXAPuc7IxdWpjI
 K6+5t9VjlYTqph69mZDYPp3Xk2LdyBk=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b200202 cx=c_pps
 a=thPb+1yXIQ2gbI/xx6itCA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=8AirrxEcAAAA:8 a=4bO7zU9-7P5UKIpPm40A:9 a=CjuIK1q_8ugA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: PFezZliHpr5QVfVueWiuxbcJSODdZtxO
X-Proofpoint-ORIG-GUID: PFezZliHpr5QVfVueWiuxbcJSODdZtxO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXwouHdAE3a0m1
 rOcIgUDrFhp8s+r6aYsuFfawUhvA3Q/1+L4C2ENeks+wOPGD+oWUYqR3w+T9CzhiTXWasU9lbu9
 9E+FAxvch4vlTL3gVVJWB0GQdkdRQitya8Y27x3R/PVdzd5ZSI8847cuGxvKrguVChQDF4jKzLj
 2oPpLBozLQSHMzndcqVFFhghitTZDNN71MdJxoT25J8+z+AbxJjg5kKTnYOu9CQjimL75Gj8gTf
 neApR3CnmmlV03Vc6teuGKry8OdStHt5feyHxIfRCfA8m5tCmxT04Q19XZ3ED14VOaBlbF54816
 h0INgchOUqFRl+Y3VT59PqYLN2lWXoy6gbMEsmO7/wcwvgvxE1XoKI+kXqNxxFhEs2HPqpfgU4k
 ceR9gtlyRtSGCMbTlmKBRZzSNQvc++MbD9wq6twa0XwYthaLCGHvjZ4Up9e8dh4xSibKvrDL8uy
 UnGnBlSI/aOM+UFIHwA==
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 10, 2026 at 03:56:27PM +0200, Laurentiu Mihalcea wrote:
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> The WM8962 codec provides two GPIO pins: GPIO5/GPIO6 which can act as
> interrupt sources. Therefore, in the context of Linux, GPIO consumer
> devices (e.g. in this case, the sound card), could make use of these two
> pins to handle certain events (e.g. HP detection).
> 
> Add support for this by modelling the WM8962 codec as a GPIO interrupt
> controller.
> 
> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> ---
> +config SND_SOC_WM8962_IRQ
> +	bool "GPIO interrupt support for WM8962"
> +	depends on SND_SOC_WM8962 && GPIOLIB
> +	select GPIOLIB_IRQCHIP
> +	help
> +	  Say yes to enable GPIO interrupt support for the WM8962 codec.

Apologies appreciate this is probably mostly my fault but I think
it's probably ok to not have an extra Kconfig here. I think the
other changes mean this is now basically a no-op if no one
requests an IRQ. And probably better to build a couple extra bits
in than have to worry about maintaining the driver with and
without the IRQ support.

Otherwise looks good to me now.

Thanks,
Charles
