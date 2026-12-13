Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187498;
	b=pNbWNtLIVf3MseY8mSFKcdihsUCuIlffraDBT85lu+FqRixb502U6JiLLE5Mz4Sw1iqW
	 McSpeaVZZmyLc5BEJB/L+gaFa72Fzk/5dY6l195NKR26vj57c3At55rMAM1s5OlgSApJL
	 sZNjBKwq0ezvwfSk2tL0LDcLMttyQ5CLZxZ7ImX8V2IxL/na5NRZ7WN7hbuvayzAxv94/
	 jbrEdOZYZVXB8bw+XYeCA0Zp3Qrvkmk2Gb8rbM670zz4B+4Yw28rQMbyY4PmtLg9uXDaS
	 YUTkozmq9i1bU96GiCj/gd34v+1u7a6e3iSFUH7FFeyEehA1LSBDCeb4dyakw77f6Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187498;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7LoPZ7ud0NpnXG6yAOInXtRg400m1wlm6y3d8wv4qCw=;
	b=cR7UHJtJQ0PErZiHYFp1FPsdwou6uIMFSbvzfuZ/qXAIrqdHFSoOGX+ACn6txkrd5DTG
	 GL3lh42q4QQNbQ3vQRauTu+Cy1sASAPpYUeQfLoE9PBtzvSeeeKADVbjzFd56TQAfmmnM
	 hGZgjmlBiEYcrbhEhNoxdeYsAY57IWMV4ic/cNoZbYjKkOuDwDJTU5lC5IGF9gvMDdjmm
	 yB2n1bFm0WwHBaNVbB8KTvgsagdtt0WooAx6rBT1Grmd1SglEl8vuLhiw+s2bhkv78fTW
	 UlrSSXzLNdy4GKLLMvktrNemfdijPRHc300EbiLIZ2RaqLkhKTUPtJE+ZQUFQMDXlrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gGEbkbvH;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="Fet/grGi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AFD606A31D;
	Sun, 13 Dec 2026 18:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gGEbkbvH;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Fet/grGi
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGVY9u188666;
	Sun, 13 Dec 2026 13:44:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=7LoPZ7ud0NpnXG6yAOInXtRg400m1wlm6y3d8wv4qCw=; b=gGEbkbv
	Hvt8JAtRXxsSIuJaO3UFZefsc5kOqmElmXZy/jdajX0eDrT3Fot0j4rA/WPImLLa
	fE+g2t8qSTJM9ZwFzHPMPvT54AU5u5dfQf9NdWVbquHAn9VaQlVhktZ1tJJ5JscH
	+9cZkcBIFPoZxz2+PnZ2/FJ4OY0D5jeOTl5jorkXOTrhZqYIoFCPQWGpvX/4i7KB
	Fmh4yBfeCvJUNLF9YhapPdyNWKmQMBsc1cX/yvdA3Vt1ZSgAwnzMRPL1UVD1rXn6
	bmFHuMopHRxa+APXKCsmCBf+mGJeNymOB1jJ54VjcQBF/BsPy8tPZksSNv/d7hs2
	v3ooUYHaNzJVMhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=7LoPZ
	7ud0NpnXG6yAOInXtRg400m1wlm6y3d8wv4qCw=; b=Fet/grGiUxbLTPM6bgu4L
	fWm5CK7DrYbE3ujQ3vaR0eD/CHMNE3hUVz2GllQWEQq0s0jh5KHRyCyEbIBA1ymV
	n3WwT0rLlxhUBKrz3ZCTlMzyuTLYP2wIrK18dPOvxITRqwGe0bYIx57mYmpNXuRU
	7ehdGILigKModkc+RIxm6ECM3G7otHVPLg4XNOZy0FO2qt4l2TCXNmnBPY9SZT8Z
	S+fH1ZtVnlZSzZTGj6aDJPdr5xbLV27CzRzfFzqLhSFdGpHuQrMIFtFkDWk2hGuI
	BVCAQhYaLVSeOyM2yqJy9uiUnJfkQCCpGTyr48H6idKLT28+MGa0n3WfMJnpEScj
	Q==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013043.outbound.protection.outlook.com [40.107.201.43])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jh3s8c8dp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 13:44:33 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Al+ykGnTwp+4uADU4UZ8G3XYFHhcD0gEvCwiiNA7dQTqomSwfOEJ9J13faxg2axTRNsUy4X/C2Gv3fcGP8ddlUs7ujoe43rVWmxBbAHy/Al/ONZZFDkRvYaFsPR5hYaO+40U5M73G4PKj7RpdDqIZAfmSkGS65G9gOo+LkDh6B6mECHW23WqtuCs15fYKm8ImBiDrcY+zwy2muIYiwUFSUB+QCYg5VeWcxMasVxXE52yZOZ8JrKlF6j7BE9WfEBf1/xhSKI3PjWb3kICZOEbX4VBgJ69faz0h0Jqvp4z4UadKfWlShWgfyFFzNg01ELQ6ARAzYcRJlFONKmGurNShg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LoPZ7ud0NpnXG6yAOInXtRg400m1wlm6y3d8wv4qCw=;
 b=Ih+oinuIkfbiahCCu0mLPZgqrSjJHtJBMpaFvwR3MLmOho0DkgAiuCZ3JIOxpZxJEewXLy5ezpELjRYJcV8EtqLia2S/NwdlqfsxcdTsLYEggcalwpv2GpHHke4vXIvF3fhZndFHn6WSCq7paYdEEWDbQNSOOkiPj7aq5sRehdTPlbUL3/vs5/VOyJdaENdFEm6SPf+aoI7Qkt2j1AoVlxI1woNuxOdqWr6zUwpgiPxIt0mNKqZRQeUIdumKlQxnyxVkzQY96Kt87ZuWFV0V+K8SX5DMHFqX504IOrXJ6rU0i7EkRHSmNVD1iBAMyxWKCHQyE4hkzXQauCBXMs3Yfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DS7PR03MB5381.namprd03.prod.outlook.com (2603:10b6:5:2c2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:44:29 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 18:44:29 +0000
Date: Sun, 13 Dec 2026 19:44:26 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Fabio Forni <development@redaril.me>
Cc: Peter Rosin <peda@lysator.liu.se>, Linus Walleij <linusw@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, xu.yang_2@nxp.com
Subject: Re: [PATCH v5 0/3] Migrate the multiplexer subsystem to fwnode
Message-ID: <ax7mnet6cQsOLw0v@analog.com>
References: <20261128-mux_fwnode-v5-0-6689b52f3800@redaril.me>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261128-mux_fwnode-v5-0-6689b52f3800@redaril.me>
X-ClientProxiedBy: AM0PR10CA0027.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17c::37) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DS7PR03MB5381:EE_
X-MS-Office365-Filtering-Correlation-Id: 67f105ad-a12a-40f5-5d77-08df59491ece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|6133799003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Iv6er7KOmnm2Ob0g+AmOavCfb3V4PdPq0FuKiAZEZ4IO0qPHAqkiZYNAx+xAOy5ir1y+4R49Wu1SDH7C2NpDtJOH2G6W9Aha+livdF2mPZKk7m534faZSG1qB0kUlKLwOtAQMqBYjP2dSTk68SAN7sir2zEUCI9Ca2rqRePztWiqeEJIwp0E8sSBmmhf+Su6uwi8fKuAnh3eEWfNJYk1hDkqfKth4u+CRbIcwL7fKrDLu23ooyKDHJ22C1v4k+ONzjcCpQr79TeIVVk6tMcObfenRlyJHqhZchJa9ayAsf7mRif5MIPnU8YCmW/BXmfCQ//Cif2YcvhpX6cW39G5vFHisNRaAx/Lbh9uIVVOm6OxFFjRgxZqXmW5eyF3e9FXi5fZnOck2J2KaK80xhDjFs/CikFQFT1ZBUdRFCbypaouUn0XMS5W+i9BVcWi9rnajVijrz42YIsSZbt3LAFOQ91TtkRK7d16YuhB4jqV8Ks43ITbCt7Z+lL/YNT3K4L7na37uS1ITkvKY7kLzgGnaWrwhVNU6nkKd/CwOVIrRfOhSTDzeB3R6xCsfo+VYz+a/ce9P3odVUk11MP7x60/y0uATEST3Ke0+IgAgjbfX0I3NL99Uwwa81PP0YjzsH8Z
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U2szM3Vld0NXVWE1TTNaeE9vNnNmaHJrWnk2NTIra20xOS9wNXlzNGRpMXQ3?=
 =?utf-8?B?TzJsbzdoL2NKUUpRQkJ4UmhlY1JkdUdMMXozZXBkTFFRMlJTQlR4b202RUZJ?=
 =?utf-8?B?cGk0VFdoOUN5T3kvUVphWS83enFveVR3VmYyemF3eVZZT2MrNVRiWmhLTG80?=
 =?utf-8?B?eW1TeURMMXZCMllydlQ5Sjh0blJKMzRYTnFlUENCRnNzV241dlBsRERUZlVU?=
 =?utf-8?B?b3A1K2tvOTQwb1JqTmpWVnMwZmF6SllFOVAvYTlwelVObE5lWnE0dGRreTg1?=
 =?utf-8?B?R2xuSlV4c1BVZktKZDVKZEtTYVNLWGMrM2RSdHpxUHFxRnhWZW4zMWxtTWp4?=
 =?utf-8?B?K2s5RTRUZHNzdFdPWmpNS09yQmtaanoxUUh2RGxVcnVHM3lJc2UrQkI1MkdL?=
 =?utf-8?B?RXoveXppREY0dmJsK0VyN3BWemEzd0FhWm1oejRndWJVdHdQMktQSkluVG5B?=
 =?utf-8?B?azFLWENRUWNYa3M4QytGN2RteXJpM3ROZm5kNG1vSk5ETUY0ck8xcWZkR1dl?=
 =?utf-8?B?RUVLOTB4c0twM3BJV01rZllhRHArWUMrNCtrOTdnT0ZkOGhnN3hramtxRzdY?=
 =?utf-8?B?Q2IxYkpGdENlN3BKZkpUZDFmblR2NmxRWXBtN1FPUnJ2WE9CN3hqclp0c3R0?=
 =?utf-8?B?QUI4MU5zc25lMDFPak5mMVZlRFJmL1pVdHo2L2VDK3hHR3R3bGRCZmdtT0gy?=
 =?utf-8?B?KzJTc0tQSnJlMTFQUWNvaWRFZGpIRGh1R2JGQncwcksxZzdocldScU1hbVd3?=
 =?utf-8?B?amYxUjNhbWIxdkhZRmtKZEVFZC8waFVORzVjTzBMa3ZORHBlRWZydVEvbnBH?=
 =?utf-8?B?K0pOY2J5c1lOUmowekFYY2lyRGFoOCtpTHpyZW9OV01uNDJNN3QwN3pXRmdp?=
 =?utf-8?B?S3FZRThnTVREQXFFRkhEcU05SDIyNWlxVzBxM04zWG1pTEFwWXdwVlA4VnN5?=
 =?utf-8?B?cHdwU2NadnpvcExDak0yTzhXZTZpSG82Q3RtN3dpdUlGelNDZ1NiMzFSWmE1?=
 =?utf-8?B?TmR0NEtoanY1cm1vLzkzUDFuTmhCZ2Ezbk1JUEVTa3E0dXZtTFhHOG1McUgz?=
 =?utf-8?B?Z1ZzOXFPS00zeDJ2WnhUVFJLNVNoSTRibmpMc0I5Zis4dXNwVDVHVzFnZjBN?=
 =?utf-8?B?TWtxaEdMRWFrRmtKQk9OblltMXlrbHAwWFFlYVIxSytGbHJkRk92aVo5dW01?=
 =?utf-8?B?dkZmOC9zY2ovVHdmODI3WlNwdjBHcVREVlhpRFZUUVhIZzE5Wk9xdTVqaEd5?=
 =?utf-8?B?VzF2VzNkS2c5K2R5MEg3QXd5d0QyM0REK1kreWR1ZW1pUVFXNjVNMWFGN2tW?=
 =?utf-8?B?dk1wRi9FNlpSZldMNjBkeVBJcTduN09CZVV0UFRGaWV1L0NrcGk1YTlIRXJF?=
 =?utf-8?B?QXZsTzhkOVg5bWFLYm1WYWxmUWlQL0I5SXkyK09UTVNqNU1FQVBicXpydDBE?=
 =?utf-8?B?akZaYjZybWwyZkNLUFoxQ3RzclpWbldValpzaUtnUmlGN3Brb2UrU1ZFbnhs?=
 =?utf-8?B?Z3NVUkNSck56VHB4V09hNTI1VkIxbEQ0MlBsbjBjb3pPR09tM0xKbDVrcVFQ?=
 =?utf-8?B?VDVpRndJRjFyN1FsZTlOd2hCQWE1VGhLMy9OQWMrUThXa3N5Z3NwdWhma0Rx?=
 =?utf-8?B?eUNoMlU5R3NQYzA1d0NrR2VJVitVUnc5NzZteGpacXZvS1JpRS9zNGVnUTVF?=
 =?utf-8?B?Wk1HT2NKY3paQTBXZTQvUTVrb2tiVmNlaDJPOUxlTFlqa1ZubXczSnBIbXdz?=
 =?utf-8?B?TlJaYmRiQVVFYUplTzc3djJEczgvd3NBVS9MU1A0WXR1RlFpc1RjVXdwK1NB?=
 =?utf-8?B?djB2ZUJpRVdtcnNQQnN1eURuSjVVOStFb1lNZFg4cHpXWnZyK29FUUMzUnZu?=
 =?utf-8?B?UHBRWDBvdWM3RlpiYUw4VGRCZVI1cXVDYllZNytZZ3hMeWFVZjRNNEsvTlhH?=
 =?utf-8?B?Y2sxYStqVDlQY0oxaDJwZGNxUlhJQ1ArTnRubEp5VWxNN2lETUJOVHBXUkpu?=
 =?utf-8?B?K3YyK2VZREJjYXBXMWhlUHQ1UWJTcTRTQXZ6ZXI4TDVoQXRJaW5SWUd2a3pk?=
 =?utf-8?B?emY1Qk9xa1Z0M3d2VEo4bVdIeTJyNzQvVTM0Q0d1M0RkdzhudkNEZnBWVGw2?=
 =?utf-8?B?cytqRThlVDhKaGRNcjRMemdRZTlkMUdzT2k2eTlXWEFwUlZ2L05LSkxrd0sr?=
 =?utf-8?B?ZnAvU0hSZlc4MEprZU9qK3ZMNlZ3d3NYcEF5dER0SVJ1TmJEUHZsSW5KTjZH?=
 =?utf-8?B?MEFrREtQY1VTN3RWbTlycDE2VnNEcXBIRldxakU0QTBtL0ZIa3oxWUlEUFho?=
 =?utf-8?B?TmpNQk04cXRlYWpSTGZ3V0tGdndyZzl2cjNGUDYyeVFKQXVxcmZyZz09?=
X-Exchange-RoutingPolicyChecked:
	Kgui1MfmJyhYMfoqYzpp9f0fsVczqb5s/luO4BMNXe/ilKSJCrIHgbdj8xrjoG7yYq5YwxfnCbfiBxU1hqAbKLsHOUc+e1JZLpSQrpw8nAlzk89pGrEkNVpO5AAJnFIgkCa2sZz3K/aEp/5Fj0eCx3A9sg06dvb610UOoXRcaTzm6y434JugBUoGBcU/VPizINU+xJ4Pb1Tan/feoLuOHp3GvfwCuPZ9X5ix+Dy0Rj8Ti1ujfqXcgwIKtnxp++rMxRXG7oAA5k42smcCG40krWyG1O+VUGv49NduWhDISEsXsGL4YRgCQVMf3t20jGBGNHTakO2vXKfz3U4p0RrtlA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67f105ad-a12a-40f5-5d77-08df59491ece
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:44:29.5812
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 83YNdqtfCZ0qgEWvQg+F7AwN9ZwAsH0kDIt76ytzwLjdl4s67brDJWZPY7kkA7Ol7E3rTemgyt4nAwRFWcutACAzagZ8HuF4YVSJrmoclIA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5381
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MyBTYWx0ZWRfX4RgYzioPEpy6
 hFTzW31QX/69bzocg45HxV5tY8inADHi8taQ4/TuI4yJzhHU6T9sncZZD/AGlMwdhrTU6sA0A1H
 jsI4eff92C349fkUBdOLicOPg1vhAX6/QiveTVSCfb/NbJusxQN+dStKM4K/TuAN5aHwsmSwhLp
 kAbjukxqyWQ4ePr7gVq8Bkezmkxci2QArGAiPW3Sfk/5T22BxrZAFR5Aur3zbMXEn+mfSQ2ASUI
 QL/Q+sYamItOJf9gm7U+dO+c2PX5OGKqmNxKQ3ZMrrHzclL42M0+kaEHtj8xCw2zcmV5jjo3WqS
 6ZXv6vE2rBJ+D4zU+nBIjWqTE1yP/zqkVFg4pGcAN31sn2sEyB4ZmG9IwXM0OarvsQVrfYPOMo3
 /nJA/k846+yhN/fBqdxOYUVq6tgQynhHBXwi6p1isWXic03HhEP+jyqcEcoCz/jdtsj/PdashSH
 XVc0sajq6vG9TNdVO4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MyBTYWx0ZWRfX6TH2vW86x6/v
 IIn6tITXbXlel9e1EYiHfmLFplEejdT03vp2sjyhz6t8PtAa6ylcgF9OLIj2aw5N3fr6JyAX0PA
 ssuq2/rcV9XRafxNSPhhmmokcA3Xpe2sYNhGTXVlxi48vArbt1KQ
X-Proofpoint-ORIG-GUID: P_J-05dnrN8aUabPByegqVeHXhBTuBPn
X-Authority-Analysis: v=2.4 cv=KZpHIgYD c=1 sm=1 tr=0 ts=6b1ee791 cx=c_pps
 a=+LMkLzjU88PdHoliF3eHPQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=8AirrxEcAAAA:8 a=4lKgSg6XD5sBYGxWomwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: P_J-05dnrN8aUabPByegqVeHXhBTuBPn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 phishscore=0 adultscore=0 spamscore=0
 bulkscore=0 impostorscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130073

Hi Fabio,

Sorry for ignoring your patches but I thought I had already reviewed
it. Checking again now I see that I didn't reply. But I think this is
good. You might need to resubmit if it doesn't apply though.

I sent another patch which could be better based on top of your changes,
as Linus points out:

https://lore.kernel.org/all/20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com/

On Sat, Nov 28, 2026 at 11:43:09AM +0100, Fabio Forni wrote:
> This patch migrates the multiplexer subsystem from using the of_*          
> family of functions and structs, to the more generic fwnode framework.     
>                                                                            
> It is a rebase of a single commit[1] contained in a old patch series[2]
> submitted by Xu Yang. The original commit plus follow-up comments were
> tested on kernel v6.12 on an arm64-based board, but this current rebase
> isn't tested yet.                                                  
> 
> While at it, a use-after-free bug was fixed in mux_get(), as suggested by
> Alvin Šipraga.
> 
> v5 is a rebase against most recent master branch, plus a resend, as v4 was
> neither acked not nacked.
>                                                                            
> Link: https://lore.kernel.org/all/20220823195429.1243516-3-xu.yang_2@nxp.com [1]
> Link: https://lore.kernel.org/all/20220823195429.1243516-1-xu.yang_2@nxp.com [2]
> 
> Signed-off-by: Fabio Forni <development@redaril.me>

For the series:

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

