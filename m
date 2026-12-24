Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798123228;
	b=etxsHaCg40H6Qlu8bZUxEdsPjC+8n8yJT+lvy2sp6Uvh8J8NO02WPIzXWj/5zCFxou9s
	 jiVjdzIKlb2r4VjR7oLlQTerkgjPJL9uRSDlsDio84sSl6Yd/w2/r+U14LR0Xu0+aENBM
	 NCckRvRIpD0W/r/2FcKfKVfOKB8iZ8NffUPTmneRmgnkzRCI/dSIuKEBX0eU8NAMDI5FA
	 CbvVkfK31UdN65f9j/z0RqNHmYQCjNMczCKfNfqY3R5YCUQzisXEZf7noLd9/KNf8Bljr
	 Fk/f0/87CSTFHMpqhU5e8fD3cOxsyeudF4RoVquGX54StDLkbHrW2dlzuvkIHwmmDkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123228;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=teX8RlU7RLzcQSIDd3XQr33vY2v9mIJkNAabu3YzJrY=;
	b=FAHYQvi7QcwR5eh8r/qyras/mKco5l9SVpG7Ri3DBOewPy68wRt0UUGxICzqsc5yvM3N
	 SYCf/LLJ9KJp8iPqmDmWWl9tEE4ya/mO1hGKAeJpu1a7cjCNiOi9wNFFpOxtgsmcJpfel
	 cDo1hpS7EBgnPZfOMnmL0fICD0I7yH99JiAYpIc+kn+xZXVZYsY5j3tmPTTq8TCljrBuf
	 9OkDw0ESfUXsDYB4Hb2f+I61WjMa52MU/yjmAXZJspuoUy4AaPsNs2JFYKHlUJFvUY1z2
	 6ZCj8hbmUohU6QxDt6Nd+qcnyRGqY6C/DLq2bcHPC/WssUhlFd08o15hV01JBco83jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XO7g08an;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.6
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011006.outbound.protection.outlook.com [40.107.74.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D79606A31A;
	Thu, 24 Dec 2026 14:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XO7g08an
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f26Vf/X7IFWIgi7aplmgTEdpej9wWjg9wmow50tXXF0zc54N0cOyWkHMDjeeaeuEXj95qnpTFtW1VYkGUu0TmUKEag+f7f73K3CJpxz31t3+RDOBHQUFjwr8qT/3q8egef8YaTXt4tW5c7pNpVOv9s924oV8DNAm/yxT9xNQbIbzHExYuEdDqVYD0M4mbxv2lIkn4AipzMZpRDVwZOm5zQQtT5tYRMoTzngI2CfmlJGdTW9XSmXtXGAUw/Ijir2UsqwimOtQXJca/InE9oL2xHrQ20kU/u1MaAp+vJ5mzue5amAeCSkjT0K2LjHlb8OptWAAhvPnfLl8J2i970EWBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=teX8RlU7RLzcQSIDd3XQr33vY2v9mIJkNAabu3YzJrY=;
 b=kAX8sMENkBKFaFWds39ceajQh3IDgjuAwroUAiaPHc/eyaC6HfEO9nJi3Dj3fFp18mOgYryPy5hVqQKevVSxp6/oIelQ5rZMk8qEguBqiVZ2uqA9Ko2GbxGfGqHHcUjvGzjnO1jUjr+i3xnBitfAR7x2rTIDVLA4fOzNQmD67teD149Gbn7A3//9w01cf2T5xeZeRvT1bjdn0vYtyZyQCnTWlErlpL0u6nVqFnXVoHbM3q+TPCb0lftRBzEMBuv1KqzdXA19UoVAjpYwTxej7G6SwTn84/Tm2r8qb7cidzdpqWitx8E1+NPEjN4uoCtb+B7Ylt4N8AcNmb/u1XAtGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=teX8RlU7RLzcQSIDd3XQr33vY2v9mIJkNAabu3YzJrY=;
 b=XO7g08ant7JCjxcRgsUbnHPNocmtnCuVCvzvWZK9i3fQagqqN7acByh/Jkro82OKJQNWS9xQFg00bb6X0gXm+epDzYOpt3XQi2ImGh+qAdJ6XCV5ZnDfzTFkI9lE+HZo2qQheopj1f45xog3lp3Dl2TjOtBjDyuyi+tmhRPQeI0=
Received: from OS3P286CA0068.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:201::10)
 by OS7PR01MB894462.jpnprd01.prod.outlook.com (2603:1096:604:825::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Thu, 24 Dec
 2026 14:40:24 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:201:cafe::44) by OS3P286CA0068.outlook.office365.com
 (2603:1096:604:201::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Thu,
 24 Dec 2026 14:40:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 14:40:24 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (unknown [10.24.8.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 3409E3000240;
	Thu, 24 Dec 2026 23:40:21 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: sashiko-reviews@lists.linux.dev,
	geert+renesas@glider.be,
	linusw@kernel.org
Cc: claudiu.beznea.uj@bp.renesas.com,
	biju.das.jz@bp.renesas.com,
	wsa+renesas@sang-engineering.com,
	linux-renesas-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: renesas: rzg2l: Do not cache shared power source
Date: Thu, 24 Dec 2026 14:40:20 +0000
Message-ID: <20261224144021.96092-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-287407@kernel.org>
References: <20261224135039.86458-1-ramesh.shanmugasundaram.vt@renesas.com> <sashiko-outbox-287407@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|OS7PR01MB894462:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a677a104-345f-456d-4cb6-08df61cbd88d
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|376014|36860700016|1800799024|23010399003|11063799006|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mFaziHTk+rznDwE/SPLcD6ivh28DDoAiDBf5hzQR/6fVch29qitMTZzwDYUaSXnmiNna/6adXC03FAxExy+GmO4PVNZlcPRGFVSowoCcZj2CpSrzeUDj74Im6I/ugn5BohiildGmgp3fMR/MBVFf4sNsvXULTyhSk7xxwR8tg2tclWAf6yUDxij8+hpERKA4rS+4VHgt+E36JsVKsvwM7wXgoyJNR0rtngbKPX8XA0tXtnf3lne+incdlUnSHG9fKqmCBwQAWvO08/gK93U07L6y+hgCc5P78PqcrfPicMKRALcW26uYYPsU3kgOJnboWUcnh9/iBSA1wzjjmIpRvMR2QH7iC0Qr3zxvEgVm+UKEsPDK3URaBC8ey3Kb2QmGl88KTfQ6zJtgX0yTz45dm3PUB6c0TfJyYH3kxY+R/qw+aYjYjkqMsAOVjzmnhIpTRACNo19j/vIfEzYfJmLkNNDvJ1hY4tof+fRyd/aiccZvQqtmEegvq49yLevQQ0dwlNcRLZ3bNEKeLSuaKRm8iHahrUN6jN5ScilxtKlx3tszuP5es/s4nnO17DEH4eT1hE2VHJNJy+gKPPkDCYHRuRWLCns1lQmqmLVHc6fOoXkdgGXrrBSsJ0ZiHfM0XeGVokt3U0YPQiiPvgBoW+s/palUExaL/KHzL4wyyRAgBHdKaok1AQ8Ov15nSoUomOm+m4gJDKAc3CfRxUyKzlUNQA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zgouMPnACNSEmBqn5DVFpeEZTunIZgox+EhJnDI9mBSw6oA72LXIOTQOhRHSe/qaFlUV84Zr6+BVG6+AIKxnBhmsaaFHALwhcf3uRxJt+OUbEJjpZEOb4SbGwuDBT9b3LURWDnA/YMjqSlUMR+uRh25m9y4QC1SGDFyZ8bqNqM5p0vWFvOsgVg8LylpxF3xuRd0MkEqpYx7Yjmp+iKk+AlOn36WcxypkAKFmSjgvVFJipJVX3h/8ZwoSoYvpYBoZB+LYBLA5lNR7s2lbPbjCFZ3rcD0doY2zWu1P9FfcP3JCDIMxtydpUqq7ZMKCPV9RIQnVyBrEpxh2zLx3blbxVnGETwz6wIjmmGS4iNfpKqVLiwkKfclsXOCtXwDVcx0Q2KJR1fMI0nfGCkPvoIVYigpMjsWgtjhFut/qRWDCmQ7jxQqLgQsy5CXZ5tBPYgvf
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:40:24.8658
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a677a104-345f-456d-4cb6-08df61cbd88d
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB894462

Hi all,

On Thu, Dec 24, 2026 at 02:00:17PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can an unsigned pinconf argument above INT_MAX make power_source or
> drive_strength_ua negative and silently bypass validation?
>
> On 64-bit platforms, parse_fw_cfg() packs any 32-bit DT value into the
> pinconf config, so an out-of-range value with bit 31 set converts to a
> negative int here.  The later >= 0 checks then skip validation and
> hardware programming, returning 0 instead of -EINVAL.
>
> Using separate boolean presence flags or rejecting values above U16_MAX
> before storing would avoid this.

Agreed. I will reject values above U16_MAX in v2. The lookup helpers take
a u16, so this also prevents oversized values from being silently
truncated, which can already happen without this patch.

> [Severity: Medium]
> Does reading the hardware power source without holding pctrl->lock across
> the IOLH update open a TOCTOU race between pins sharing a selector?

[...]

> CPU0                                CPU1
> rzg2l_pinctrl_pinconf_set()
>   rzg2l_get_power_source() -> 3.3V
>   val = rzg2l_iolh_ua_to_val(3.3V)
>                                     rzg2l_pinctrl_pinconf_set()
>                                       rzg2l_set_power_source(1.8V)
>   rzg2l_rmw_pin_config(IOLH, val)   <-- writes 3.3V encoding at 1.8V

Holding the lock would prevent this interleaving. However, the same final
state is possible if CPU0 completes its configuration before CPU1 changes
the shared selector. Serializing the two operations can therefore still
leave CPU0's pin with a drive strength programmed for the previous
voltage.

> Even when CPU0 requests both power_source and drive_strength_ua, a
> concurrent switch between rzg2l_set_power_source() and
> rzg2l_get_power_source() can make rzg2l_ds_is_supported() fail with
> -EINVAL or program an encoding for the wrong voltage.

Yes, -EINVAL is possible here. But this needs two active users that ask
for different voltages on the same selector, which is a DT conflict. With
the lock, the last one would still win and the other pin would run at the
wrong voltage, only without an error. If all users of a selector ask for
the same voltage, this cannot happen.

> Similarly, rzg2l_pinctrl_pinconf_get() reads the power source and IOLH
> without pctrl->lock and can observe a torn pair.

Yes, this is also possible without this patch.

> Holding pctrl->lock across the power-source access, table lookup, and
> IOLH update would serialize these operations.

For the reasons above, I would prefer to keep the locking as it is in
this fix.

I will wait for further comments before sending v2.

Thanks,
Ramesh
