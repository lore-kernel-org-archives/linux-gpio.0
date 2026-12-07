Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640825;
	b=SvYjLdMf+IflBr8w35P60Aw/nqO63K+i68l+Nq7H+dxwyrvBrAGuxbH3S8xCbnje0Ptw
	 hXa8X+65bQWlcuO4WbIouKAtM+13QHbXbI7r41MGRI7dCVApehi9kVAzm/fH7cu0b+JWl
	 2PB3hiAwxK5qnfK7UE80G1FpRd8HTi4Ir1M3XTGbmk7CSr+c995FNumsdov8IrvJNHPx+
	 fVvFar8U+93lZiiJDpUutIA1sW8wBHsBJXyUGEO5xqeHu7dGyHSgZITRop2MOgHBFvD5A
	 ethb3aKPFn6N/k3I+gNVPYHYPSR/aSL7CfjdiMk3QEKRWMFN0hYH9Nx8uVT7g+8p5fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640825;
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
	bh=Ng/Tml3ZhUqKn+FFOioWDFBDAM1QhYL0TJJSwdiaCPI=;
	b=zzHnS1dui1WJ5XbHcGLIQcJnSl+LEMdYzzQXYqzxjBhm5pNxId5GNx2CkpPIsTeDfxkJ
	 tyQDm96pKBp1tC129f0HKj0KkmvU6Op/ZMkMmXHyttPDclti7PgNJGfAYDGKCTnt2PLpE
	 TnBY3x35z610JWqS6y5a0ZeGtFcKGd14GQOkeXkNnPQXavIDnDjzEQktv67TdmbovVFUz
	 1WZnC9kj/Ffkkdup8A3CHDA5+5SkFOboy3UHiP/IXobtAQRuuRTsMjfm8DPqA7j+w8u3b
	 RibgA9NeQDZ6PXUqebl86+4rgfsuiJ+NciyTCzBi99XykQPbeIqDqpldfMpLKUrpRAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oB9Kr9QN;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=z8vNf94h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1450F606A31D;
	Mon,  7 Dec 2026 10:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1450F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oB9Kr9QN;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=z8vNf94h
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77IeR03903533;
	Mon, 7 Dec 2026 04:53:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=Ng/Tml3ZhUqKn+FFOi
	oWDFBDAM1QhYL0TJJSwdiaCPI=; b=oB9Kr9QNpnY9oBdXOocQU9bclhChUuinQD
	9usfGRweJzQeoO/pwL92wdcP/AGPqfnjy65dgFD6kJKYxtQ9XIMODH/BwmYGcc30
	9/y+RtAD3uWd0wa2BXcqHgvP7lofEIRkl2y576QC5A7CO+BPixEs4VoK0Wl3FvVd
	lL6XtdvqbHq2IZmcWTJ2eqfOIvpIfVrZXId8I5C944NxFF4uM+vfzhwWUX72gVci
	SUfHsrs6n6sbWXl0ESOCrSPwEtRuPLzoyBGK4v/7IMbBek5f/QbceZQFtQuxnLPj
	5IDiFz9KHpKORC8jboCoekMbkJsfITMwczV0LYGbSN1KhfCxsC3Q==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022092.outbound.protection.outlook.com [40.93.195.92])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1t48r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 04:52:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZxvW1XJng8rcMzraxKsTg7a7qH22kU2ZN3h0HF2ATpSMt9tr02JS+7eDdtcVFQZV55T9Su9nWSurJPj5KpdyCf2xnu9rAL8J1c9+7EHefCEPRLrwwlDgB5A20DzwbXApagXUGZGCiV7tAsPAq2LCt/zokqQGRBavNyv6w4W3Cm1Xv+u8jAAZNhGvH7oMa86G2oYaOlrRkefBySWYzlSX/9waoSs0jge01EeViw5tRDpGadL+ZYH/k97bvWGxJ7UJsuG1MPuJf7T83V5aKKx/C/Zhb1YKWPCBiImE+cosJKiKZxT4W8/JfYTva5+ZjveJVRX4Mf0y0uV/9DIFC9Dxkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ng/Tml3ZhUqKn+FFOioWDFBDAM1QhYL0TJJSwdiaCPI=;
 b=zNtTKb4SLvrvT9JSqccg6P3YeqKSiwHpmE64QC16k4XAf9rQsGrqcF7TmBdz8ZSyjcia1G+AgGmPlhyyCzuBq2EI+ttr2IAVC3pJw5ZsR8KE9gik9SMeE6+wZklOsdvdft992G9vd2xAAI7cteS955uZmEnwmUDUyq/bqHlK8bUqw68LG+1VlSBSM2+14Drk6M73/eJm0makt+nw/l06adJNDpF8MBlNBftoEp3hJW6dtVPPR6K6tMcNPZvncu/0P8pcqBGHsd7lyN+MggyiK877Z+dlf8Ej+FHw3UNMF3IA+J8NptpALHikVIxmW2EKgy8uNLpJGi2a1tS7R6HDpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=bootlin.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ng/Tml3ZhUqKn+FFOioWDFBDAM1QhYL0TJJSwdiaCPI=;
 b=z8vNf94hj9Q9WavpFiyZEHgRVdJ1skyJqCXe0agoYmJQagiIux8Fa/mCwQ37bVtPiI1K0hnvEaVVV64fHnzKLyYEgSSEKxUbmquovc71HTO1Kd1s+ROltQScMbuvHx4sR2XO21jrXpSD7gCn8Cxb2OQwyF0BpCv0Qj3nSsxiyn4=
Received: from MW4PR04CA0089.namprd04.prod.outlook.com (2603:10b6:303:6b::34)
 by DS7PR19MB8855.namprd19.prod.outlook.com (2603:10b6:8:250::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:51:38 +0000
Received: from MWH0EPF000C6185.namprd02.prod.outlook.com
 (2603:10b6:303:6b:cafe::90) by MW4PR04CA0089.outlook.office365.com
 (2603:10b6:303:6b::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:51:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C6185.mail.protection.outlook.com (10.167.249.117) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 10:51:36 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 7018F406540;
	Mon,  7 Dec 2026 10:51:34 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 56AC282255C;
	Mon,  7 Dec 2026 10:51:34 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:51:33 +0000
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
Subject: Re: [PATCH 10/12] pinctrl: cirrus: cs42l43: Fix firmware node
 reference count underflow
Message-ID: <axaPtUM1u+WMrkgz@opensource.cirrus.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-10-8589cbd35fb2@gmail.com>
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
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-10-8589cbd35fb2@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6185:EE_|DS7PR19MB8855:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c3df8a8-ec95-433b-407f-08df545010e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|82310400026|376014|7416014|23010399003|18002099003|16102099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	HvLxTsAW/Qhrl1VtR26xU0BooUg0xbX2qZ/MVcuM3w00Ub5i5O0MJEPi+Cg6/Yuqr6fPm35iv+5azR80GT9++Jk2V3TxfgpFr48Gx7Hy0ElbxnSKeE7AawK0PZeYNzz+Jw0CDK388qCmeWQ6Ld93lOMEz/USx3u2fulabIUuTOptDpCqXRRGZLsIxXTTstiGyx9KCXp7ITpkHovQFFL4diAW6ZGSUcsYYXPY+pVpgU72IPeXONMhJXNjX6SRTEkdfjbZKZiXrhv2Do7/mP3sY2XVx3Wwa49bzTzfqe2KUl88iwZ+Xz8dQQGhlNpyrCUSj1AMFMBH5dXxciEYl9TORgYFKpy9gb0Wf14rwgtKcfui3/RjJvkDqP7TY030UsmAOwIJJ4kyOVwGinkjdHrCxQb+LMdkk+whmEWeBDJR6We7SuNOFJrNX45a4byn+3hV9iY/zhTA7RpWQlrduuwo2JWMPHoQi/bXFR+8RxZLXgVu3cZuo6VSl7eO+MWH2t3k3TGj0q7oAF+1eiQd6ZiNGWtjAvWPfgv1vIO1/X6Lj1lB9xIQXYxliuHg7Tb5oEOuEnBQxhibA08IxYT8ly57G93Pkwskcu5MFbDziPL9u19nH9YP7QUbEVENd6Vs212AfR/UwopVrOPamqQCEZd5OMHjcZGHxJHzeKUUjINVAzDq9SmNbnkbogf/p577AYFv7S1t0yRD/KEH20r+VU8+kQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(82310400026)(376014)(7416014)(23010399003)(18002099003)(16102099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	U++T3TJ9kL42jFk9YxUtDKI+AADuOlzOqU842G7kJAPDMwy3FrP12lI147HqTb/WQUAr8B704U+M9PIm5f9GEk+KtxbWU4UGoL6ittWOTWWM4F4iBP0IwaDQ/N7zVYQIIZouq4VTiGXTaIy/cfP5DB/HfWUG90oSkMBrShQyIH0NpOQqd6CelHthO6uG0l51FJcNDVkJjGmcTOE0tYESPrC760Bt2tpBdKHhw51IGNNs8zvYBO7rPtF4+2+0xNU9OpIrssAT4368OLLDm9sv8mmYLLfKegD/23O43Aki6D3WKoY/KdzDBqaUCzbUl95zmlHSxJrSjliOzlY6vzHtdNOAKa8rL8RUGKWlh+GCwFJGyNlW18ttgPfWvhhH7ojD+O9TQdCCK6IX+i0ZOGmREd+QFd04mvk7hgp8GLPxn0h+SD4SB6zvuBJYjVvh2vvK
X-Exchange-RoutingPolicyChecked:
	B0I35PlaqGApKcdxsJrVUGMhZR47uLO/HBHDDkWU4DojCiA+5qu92voULbSG9FB5LJKD2c4+fLd6CpFrMW8/1YrCLiUPi191h2ZgEv6MXjPboECLS70XshbyOFGmIPYkI3yvmGJvDO+MaFGAHgDaRMD36sJyDfFDFTD4F0aVjrspd+2rdQMYtuz9BV93PHl6lTfVkQjI0UL33q0K3WHhCTgItrcrsuze2JMG7WJyJtZQtWt7F1jZAJCdZzb9lT4GGTtzmTK39hrRtZ+WJS01Vlr7i2LzVU/VBiODiAKhYVufa5YsJpuzMY51n8q9bGbUPTndG6Uu5ZmJ85fYkdaDFg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:51:36.4010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c3df8a8-ec95-433b-407f-08df545010e0
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C6185.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB8855
X-Proofpoint-GUID: hdSQ6N9cJ1Np6Bz4DNYOqjglWXFkJxBL
X-Proofpoint-ORIG-GUID: hdSQ6N9cJ1Np6Bz4DNYOqjglWXFkJxBL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXwolLbw98OWCY
 Jr6xRdjgQqZVu7CCbmh9m9zNF8JvXSbPgPVJ2mhU4xFmtpMhjAO+/oxnRWEfmWhLedd1SiYGBja
 zLy6+foC3HeQZmTK52v4F8/cjx3RgMw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX8gyyDqIHzWVq
 f83HBy8f+gQXQJx1oXfm6aru+8NrmqzoD090+gobsM4wAhc06bLZDbwzqlmIPl8CmZWj+RTbUfi
 X9KR3DlMEsqiElggXD84B9cC7IkTe8NnmY+MlSN1Dh6Jxi0gK3IhXpDVUm7jtDS27xVeJOdoED6
 kaMlA3GRhBPLv8rEbg+pUdeUPPrJ7qeUXYKy4ctnz5DzxoWcT/i5ykU4RALNW2uSKnxhMcoVJi4
 hiNZkxthQABC7OUPU3+zuQ4NtjFi5ylX7iC9oATHnp8wEd2Nj9ylhML6IOWjKN8OlH4hN86fXDX
 XRnrphR68Ryi4jVfivnQa5gV7YD2X2464IRzt3tkKeTp7Ez5w/DVmH1+FpeA+Ja/8e/tnLuJwnx
 eQZ11T9sPzZsemJKSyGmFSzczFY240I01mKWr6YblagOxpnwAl6b24430v/UZ1W9z1LqdKTpg4F
 NhAcVmFwfTi//n0AuJg==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b168fd6 cx=c_pps
 a=Ac3+gfpr/4H3rlTWwaJ/+g==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=SkppHjJJ4jvJWunPACwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Fri, Dec 04, 2026 at 10:38:38PM -0800, Dmitry Torokhov wrote:
> cs42l43_pin_probe() mishandles firmware node attachment and reference
> counting across parent configurations. When an OF "pinctrl" child node
> is present, commit 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in
> cs42l43_pin_probe()") drops the child reference via devres while the
> platform device still holds it, causing platform_device_release() to
> put it a second time (with a use-after-free in device_del() or
> platform_device_release() if a dynamic OF node was freed early, while
> unbinding without deleting the device leaves child->dev set). When an
> OF parent lacks the optional "pinctrl" child node, that same commit
> unintentionally falls back to attaching the parent codec node instead of
> leaving the node unset as introduced by commit d5282a539297 ("pinctrl:
> cs42l43: Add support for the cs42l43"). For non-OF parents,
> device_set_node() attaches the parent MFD device's firmware node without
> taking a reference, causing platform_device_release() to underflow its
> reference count and prematurely tear down any attached software node.
> 
> Drop device_set_node() and supply the parent device's (or OF "pinctrl"
> child's) firmware node via a per-instance pinctrl_desc.fwnode and
> gpio_chip.fwnode instead. Look up only the "pinctrl" child node on OF
> parents, leaving both fields NULL when it is absent, and release the
> probe's firmware node reference when cs42l43_pin_probe() returns instead
> of via devres, because pinctrl core and gpiolib (with the companion
> gpiolib reference-counting fix) each hold their own reference. Because
> pinctrl is registered before gpiochip, devres LIFO teardown also keeps
> the node referenced through gpiochip_remove(). Also drop the manual
> fwnode->dev assignment so gdev->dev (registered with gpio_chip.fwnode)
> manages fw_devlink ownership and clears fwnode->dev on unbind without
> violating fw_devlink invariants.
> 
> Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
> Fixes: 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in cs42l43_pin_probe()")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
