Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598311;
	b=1d4nddtRe0Nz5uJqksXfCQlRbGge9K/Z59hBgNO+nz4L8JhegMy9IlgHDtD/mfvVy+2M
	 KBwVTAP3+CePGXONlLFcC7/UBkOfs4X9ngia5kGqNKNKrE8ujq0FrzbNjXStZWa+R+BcM
	 /SY89Z7KsTQT3uFkPTVN4yjWMWNEeCB8xerrscZXXMmqVR4Jvlh60KRpm2pryJt6tE6W6
	 02Ovk7lXB9jnnysy+3RwjI6lj+3eruWkPy2oj1tTS1jk70nqFgNH/cIJMw34U4WiTFp27
	 iNMbE6IOj8Os7fonZ5GODVRl3Ef00BvqboVf+zUSVHRATmUkksmguIdw+QkfIvfQXNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598311;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=RRRwCQUrq6DJ6WUlDCDsTUA1lhOEBGdaJNASYT6ULX4=;
	b=vpVsOmrTShmVt13unbefmpfANzOHWjyrSzJpvDZtVgyM+GitzwSja2PM/T5oEX0y1y4O
	 qPP5itRQKc2kSTh8zIgTR1LoowN23+5KZLM9fBN5vnbttJBDUGASgX01c87d3QbGOd4pe
	 uStP54GOQ6o+PUm8YvAJ9dQQk/6OzVZXRBpdCug1hFQKjDfydzX9PMmIovlacd4NWobnP
	 +rZwxFPCQUrLsxx5nkntOKc4d99X/V8O7MvZaqMZ4N+2lCzNvQWFE5+K6twD0eoWfS+pP
	 TfTDClTciAUZw/D7wdXOig912GEMP/6hGFt0qEPzUyjUfGAeZIPcmGj3JcWesf4e3hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D6B1c7ah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013070.outbound.protection.outlook.com [52.101.83.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8184F606A6A5
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8184F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D6B1c7ah
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d7Da1NZdjo6SiFBFcni2yIjmpcxF8EWOalLoQSTGzhu+x9QozUSlpppjsrbzXJ8u0iMZzOijY9I4zSXkNoUqTvNAbvScxHGovYUTJPquk/Z5VA2VCVDE1Gm0j7rbCMj1Dnm6H20K5bbRDV+8zxPmMs11uRri+nJqYA/6RRrEtVCs0jjOi86Lctr6FLmRwUH2R7Q0/QTnS8rlyDQddSFFwAOD6EWkWiHFpEaaVPVx12b5TYyBraw2E1uaA/HdSk27TA6UCKPzH4LFyJKOZcme/UFkBUdRlgneZoAiwRFodeyLtfNDteeaqQmVYvHfSw5WjjFtGvqU44OFcUBXJImZFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRRwCQUrq6DJ6WUlDCDsTUA1lhOEBGdaJNASYT6ULX4=;
 b=ZTnnwJYP9DA9b1z+8a0nY6N3TKpXeHjMNoJInSkijMGDr1oByQWpJeeNF2mxeUxscL0fmu9RqUkLw0HcIN2lobNFIrlP2bbCbBeDzRcE28xn1M5crlAQ9viHPIFKGxsWSP7JZJmwB7fz4JVOhcpkl5z16t+jzTZXZ7lZiHbiVAwhuKhyE6DpuCBC49gKsJHi4RcohxnRCyGFEq4zE+2fbMNk0dkA7GjR67QOT+2clG7Bv4fnG1GbLjP9QJWoIcFj9O7jYZZaNJ3MW3+dNPYTFObEiPHJ2Vc46Zu1HbZGN2xDCnlRZEhYmZwL+71nzyuzpE7K9wl9c1kxi28LUJlcCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRRwCQUrq6DJ6WUlDCDsTUA1lhOEBGdaJNASYT6ULX4=;
 b=D6B1c7ahImTDlJ3O41OJkvczvv/3bXS7MObL86LNoJ+XZNvdJwLDzVJzHTc/3QY4zZaDG+9qjWbo+ITi3+az3YMtS3F5DZw9920n9QdarBvCdu+gUNIX73WxWfSfyVL8C9+y7wVtYFVYZngZu60XsSzwIvdWTJBaX/kYKehKAxbKj4QkdYdxUIgGZJRoWQF60KbvNKy+Q+1xRZltKryq7xppW63eBPFRbwZGexa5RZeoj3AYb7+Rj20ksG8SwgPJIOSSjVASh0sLvQiaQQJbk+D42DqqLMg2hxsBbVFwJcq4E/bg5PNDRmkfS2ux/BnZj0gE0AmzPCmuf3P7mun9jA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10736.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 12:51:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:51:45 +0000
Date: Fri, 18 Dec 2026 06:51:36 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shenwei Wang <shenwei.wang@nxp.com>, linux-gpio@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: imx-scu: mark the chip as sleeping
Message-ID: <ayUsWN1ZNG4yEAv7@SMW015318>
References: <20261218011013.1668682-1-sashal@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218011013.1668682-1-sashal@kernel.org>
X-ClientProxiedBy: CPBP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10736:EE_
X-MS-PublicTrafficType: Email
client-request-id: f893dfa2-6ffc-4328-985e-d2f2eaaf08a0
request-id: df14a5e5-8dcc-4817-325f-08df5d05ac10
X-MS-Office365-Filtering-Correlation-Id: df14a5e5-8dcc-4817-325f-08df5d05ac10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+VEovmP9zQb4P0T/6eT1O+tesldSePqeOrBN+PT2GbohL8loigehTY//VxHHLs/4qhA5C/re5UtZYJeuUFV7smbGrbdvcoyGKqctihlZ/PQLFhKxXVcqIAllnN5uk7UC3UefLmlvUKW2bvFhbPuQotqbOSx7kbZKM8KeNkwHWIYDAiQz8LnIaddNsVBpYMXQsL6j2e8LWOmIZAJKYM7vU9PXxjB4mNhdfrE3R4SeQ2UGTpwMylBGWg2QRXk++3JQwZG1MJdzU4s6KJGAEsyah/d972ZyXzGej4Gbw0bnVSkUHNmbbbQUB0q3cAEdxbZaFokjeb9nuKODF4ixJPSAjlD1gMJt5GKkkdp1haI+45XEPt0nisFLadN3gzCGljJ8czX1tpzxy26AAu7noz6A/mySpZOFntPmEZqTFPxnxlIctdgIWG+V+zen8CWyDadwvBlRX3sIfzjkrVbcjToUFDVB2ljxSD814FxqFM+4b9OCIGuPq568g+w2VDJUufFUa076jjucBYr137w6y40ChpNULQNb112LvLRfo3JXA8Rkt+Sy6Do9TyncNwPF8uRV4J67FgV4mvvBWuguynderORp1pSCAT5SAX0DNQJKmav5paKQtnEc6gRPFP5PTMPoHYpGnSpCPEtee4jSbeu0MVAPRtl34x5X/RyigPJGM6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EB/d4W3YPRi+VCJvYcMcJMcXhW4Flyw26dVozTx2x6lcoE3euiMpb38JbI1C?=
 =?us-ascii?Q?ieRiQNwTOmKr4zhhAjxBWMcfeUgf+8LT7BhkGIUVyI+q5fep3kF5xTHibGo3?=
 =?us-ascii?Q?puCGnh66Jr8sxqdtKJJJJuF1SvFvhWBJfUflR02BaV4TlAUSzlwmxgfirmVD?=
 =?us-ascii?Q?6Gg+Y05eARLAARG8zMaRN+6aGjbCdrGroll6nNHsSl+llgCDlWvi5PtoWGk5?=
 =?us-ascii?Q?h5auTSJZ/Fogh/ONJ6waeKsJpYAOkApknyHLUNhWr5gEq1B0umrYEWPwaq/F?=
 =?us-ascii?Q?GLBL81hyZU44jhyFIx8b7lvdcewNunjfZRBWz1gr+m1jI2fTiSzbSwSWGMQK?=
 =?us-ascii?Q?KG6GERsMieRcXOhDfJKF7lBhRGSjS9AZ6oTpkGt5UjEN+8uDfj1u+4hzxVrl?=
 =?us-ascii?Q?ZBDKSGjCV+6AF7Kj09waTg8Y0SucAefG2wTx/PNijVneegbVmhjiKRSI8km2?=
 =?us-ascii?Q?B3EHnqZ0iI4/gPm5pY27t0qcw8zMEAgKlJKHrUD+luOlnDMGQu7IubB27w2j?=
 =?us-ascii?Q?Qxq6mD3g425/tIh01qUd3d6/mGRdprpjT4dH9DEZ+K6GZ8jNz2IAO9syWAm0?=
 =?us-ascii?Q?tHiF5uyKCa/zmrHMQwZ5FlUtMyzEo5AT1Oxv34MTJ1Yoi3d8CtQpMpi7q5Qn?=
 =?us-ascii?Q?kV3Ekg1ZzvIvJgKovir7iG8jnZUIgWj42Mw/sksSlpOuYYXlUvs7Er72jqtF?=
 =?us-ascii?Q?cUb4vGr11HwbKNK5+qlp86e63ApvHUt+i4hdOKqW2qv0MXyiXtbN6EsSfoVZ?=
 =?us-ascii?Q?HhzRTkBoBrVOJ66lD4JBmqJkYqxQlFH3x5b4xAr2fLsOJ+k+ZPd8IX3nwHJR?=
 =?us-ascii?Q?TkgcqDAQ6BbHFwGN+YzdaW+8tOKhOddU16RnccGoY3EabZ0UayCL3d6HVjIX?=
 =?us-ascii?Q?wWrrFRpFhrC/4OgRK1H+WxYlCxPgR/zRXQ9O1sIYSQwd6Qw5wf3KhzcCfHu1?=
 =?us-ascii?Q?RbEg7Oi4XgO6EG+GI6ehvzp0EzDYZ3V2VqFZjeYWfmwxQ6SNZHz8IJGlGpQs?=
 =?us-ascii?Q?weqqnsle1M0pX+UQ5Y5EZElESwp5bYwGtw6EIbzJyzhOl7pF/83m/9ZvmxzJ?=
 =?us-ascii?Q?FT4H+YpHkgEcE1dtykpSYVV/Wst7PJP99UtF6f3puGzKcXHpAEf3xGMglLCf?=
 =?us-ascii?Q?ga1hGrFVavYNXDR68+xzLrF2ecO73lQGWKT3UAP6NucC06EFaDy61mZQzRkh?=
 =?us-ascii?Q?6ObZDt2XudH/zIliqqDK0eXI53bZEuAa3xSsyrJHwgaaFmk3zCEPlQb6gPBW?=
 =?us-ascii?Q?PhuN1gwAujGq38ybiA/MiZNIoKCqDH6u0NOyshLfcUUioLbxkM+DoI7QQO5e?=
 =?us-ascii?Q?E8zSHFdfKyBtJGlT5hkiYzN4cNS2WA8kesMRpPGZ1kTWFc1QSd2V+V+w+HpE?=
 =?us-ascii?Q?mNlnvhJBUdd26b3K+u+sMx3mYk0U9Wck+wtZIWaOKke1t8S49ODbAGq8Yz/e?=
 =?us-ascii?Q?xZZYKkkVJ8WE7I43/hGudC6RQa8zORR4c1jqqJL95iRFuPvhdXSG7fM22ML/?=
 =?us-ascii?Q?dslHFzYSsY+ACKr2zUw3l8hk4T2MgMLVhs0h8q4clYYBVTnqoENDJwfOKb2A?=
 =?us-ascii?Q?qijik5RXheF9/FBWfvrJlbOWcBUzpL5EAD7gOAe+0TxLUM/yiqAExakB+650?=
 =?us-ascii?Q?oMW47AZ02aD988u6jKYy0EjEF6jzZKISJFsEjPfJn5SUblgclA9x4ppNgDAu?=
 =?us-ascii?Q?YQNP9eEKAd95M0dHeV++wvy9hmgEyh1AIgAq4bbczSqTDEetV55CzI0c3hiB?=
 =?us-ascii?Q?vtufL7fcOkCJInw3tvSNnS4Oiv2PZOjC5d6J2usNTW75RBjqJk3E?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df14a5e5-8dcc-4817-325f-08df5d05ac10
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:51:45.5792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M3roYl1iPiKeBpswSRiNgJKnxhi6lLtZxohpv+gu2IFbDsMc0kVJVqzFxqQR0vLtJ5ny2kutfoTz0+o0y/vhM4GgJi42Fzw/nQtOYOebu9b+i2uSzIHSDa31pFoP6zi1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10736

On Thu, Dec 17, 2026 at 08:10:13PM -0500, Sasha Levin wrote:
> The get and set callbacks of gpio-imx-scu take a mutex and access the
> line through imx_sc_misc_get_control() and imx_sc_misc_set_control().
> Those call imx_scu_call_rpc(), which takes the SCU IPC mutex and waits
> for the firmware's reply. The chip does not set can_sleep, so
> gpiod_cansleep() is false for its lines and consumers may use them in
> atomic context.
>
> leds-gpio is one such consumer: for a line that cannot sleep it installs
> a non-blocking brightness_set callback, and the LED core calls it from a
> timer callback for the timer and heartbeat triggers. An LED on one of
> these lines with such a trigger then sleeps in atomic context each time
> it toggles. The GPIO aggregator likewise calls the line accessors under
> a spinlock with interrupts disabled when none of its lines can sleep,
> and the *_atomic attributes of gpio-virtuser call them from hard
> interrupt context.
>
> Set can_sleep. leds-gpio then uses a blocking callback run from a work
> item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
> attributes. The only in-tree user of these lines, the fixed regulator on
> the imx8dxl EVK, switches its line through the regulator core with
> gpiod_set_value_cansleep() and is not affected.
>
> Found while looking for other instances of a report from slockdep.
>
> Fixes: 0bd459ddf9e4 ("gpio: imx-scu: add imx-scu GPIO driver")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>


>  drivers/gpio/gpio-imx-scu.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpio/gpio-imx-scu.c b/drivers/gpio/gpio-imx-scu.c
> index fee133c6812bf..ec65a21909259 100644
> --- a/drivers/gpio/gpio-imx-scu.c
> +++ b/drivers/gpio/gpio-imx-scu.c
> @@ -101,6 +101,7 @@ static int imx_scu_gpio_probe(struct platform_device *pdev)
>  	gc->parent = dev;
>  	gc->ngpio = ARRAY_SIZE(scu_rsrc_arr);
>  	gc->label = dev_name(dev);
> +	gc->can_sleep = true;
>  	gc->get = imx_scu_gpio_get;
>  	gc->set = imx_scu_gpio_set;
>  	gc->get_direction = imx_scu_gpio_get_direction;
> --
> 2.53.0
>
>
