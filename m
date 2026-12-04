Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372153;
	b=N2HioSZlAcygMyDRhCrfNCqmRH3VIkOdF74c8ljKzE3W7Hr4SD9crAxiFLJsPoE6UlxJ
	 hWMG60pxfcgU95OANqb1uiSNRjOKYGZhjuxssOXR3130k4v9Zzwy8T/CiOl0hY4MfMSAO
	 4tW5BPLGZMpfkD8LMmwU7bTyd5+eNce+JAFe9EL7+ELUjjYSqcSFhhjzCdb15Uyz+2feE
	 5fiF9F1/HyrWF0Jpaq/u+NpwcKqGmFq+Yia5XvLn1wPKMehyOvkOAg7tk0Etsa3oKUAoc
	 gGYtyJlQHKDiXbBxiiRNLvE5NMb7GDd73y73YOMB4bTtI7NNROCCdMwNu/yW1G9pv1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372153;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=xOzy1OeuGH/XTI9qVGJOzwgN/dNKaVNVemKtQfzAKfY=;
	b=GEwBg64U5GHTunWShs6GX0YADE4T2wtqFSrTAUq+vO8kYfpmzJpb/zl5Qz+8skzAZEif
	 PsplIf+iIUWTa1+qecPxZP5JWTsdLco9PnV1DDD/tSCo//ZEpVEylj7qRGS6JjzkWuxZx
	 oEw7Nl3ySM4BAQSuVzWx/wE3OzSb9n43kE7koQHwC0W5S/+A9QmSozxQvC9Ik3EDLo68z
	 AKHQnlhWaXp8Igo2ocwzaouBGCY/hpBnqtNr3NL21NvlVZn913U7+/v2SYrJNK/AGDp7Z
	 1H2yzQNT1/cIk7XEucZpS7uJi6mH4K9yVJ2NK9TB6kanoB4xKROAGbzLsJ7JHp/bQKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=brPBq5rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.29
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012029.outbound.protection.outlook.com [52.101.66.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA6C606A32C;
	Fri,  4 Dec 2026 08:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=brPBq5rx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eVAIPyN+qHOYsnmIVXqAlKEdx4YaQx3jRwYISaayLEw7BbJoPRXk44ud32How3RAkAWD5bgBeGAIMqEjWAmPCl2ariGKLVlDJCPVkuGxhQJsdhEa9VLmnyvK/Q3/x5pc3Gd/+V68H7WivnzDCqTZnEuail24cP53S4kLIw7V6bSh6ZJZDPI1ZesBrIq94xPGSBwl0f0/WnjN1nMpfmPCTOWko8t3fAAm48pmahO0zTsvxaBAbimTJdEiTwzQwEDCuA68OfcLk+8X9/R9YMCr0yGiCXt1YYKlidAr7A8PwOSSe8DvQIqJEzmeU818CCsjiQVf14UIGu4D2MI6NU4hbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xOzy1OeuGH/XTI9qVGJOzwgN/dNKaVNVemKtQfzAKfY=;
 b=dGmsPE3iFZvm6SN7PSmu/ziKEsIjaSxnBK90hbjEgdfRq89xFCCAZQJ2VZvV8+vb1d9GYQbxX2fmM81nj4IqKIU7m/2TrEtNf3x8VAYx8nWnzb98ycnGT8Yi4H6/mBG/Fg0XLNU2j6LlpXIOg89b8I8oJlHq3Ax46XR1ehEdJGshrgE5ZUHaJf51EFvYD7lDvJSJ2TumTXTIEi3lPqnULp2FGgVN70q32xnPCGqxsR3eo1CYNWLcydXh6MvEUlM0yb9h4cqllGTmYnIEDKB+AkegDiUOf8qhfdkFyiHrD0ITbZNnlpLtw9TJR92lvbSNPsW0+j16f7y6rnMj9aUU7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kemnade.info smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xOzy1OeuGH/XTI9qVGJOzwgN/dNKaVNVemKtQfzAKfY=;
 b=brPBq5rxo/kFbs3vVzw/op7YYR81e/gGBsoX4lpu8Hz39R0Y7eYaSStpyEtflC7KNveS8ZdVC7N/inxLXUqMNIY44Bq4ViO0jX3nlntM4kGvCxWWwlTn8OyTTdPjUvJYBBwhuJN6mg8L+TJ11PPQO9XYEtzdUpxXGI7cJD8IHiT9J4Qc4pLL5mfYzYP6W/mPtjtsN+OkLmueQmY9AYHGpzqa4ACpdJmtqOFfYc/iOGzNUqPvXZKvzDjMumSukCiRF1tRK9kloPI20LUPJxI7wRDuG5UhkMNmVO/pTG3pQfHSpFLybCEXexFUpRhn0G2GUAH9+U1UVKc2YTly68tZZw==
Received: from OS6P279CA0011.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:30::14)
 by AS8PR10MB7374.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:616::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 08:15:44 +0000
Received: from CPH1EPF0000052C.eurprd05.prod.outlook.com
 (2603:10a6:e10:30:cafe::32) by OS6P279CA0011.outlook.office365.com
 (2603:10a6:e10:30::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:15:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF0000052C.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:15:44 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:16:51 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:15:42 +0100
Message-ID: <1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
Date: Fri, 4 Dec 2026 09:15:42 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ARM: dts: st: stm32mp15xx-dhsom: fix bridge reset
 polarity
To: Andreas Kemnade <andreas@kemnade.info>, Neil Armstrong
	<neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Robert Foss
	<rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
	<luca.ceresoli@bootlin.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"Christoph Niedermaier" <cniedermaier@dh-electronics.com>, Marek Vasut
	<marex@nabladev.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>, Linus Walleij
	<linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>,
	<kernel@dh-electronics.com>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
 <20261125-tc3-reset-v2-2-32eefcaf1460@kemnade.info>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261125-tc3-reset-v2-2-32eefcaf1460@kemnade.info>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052C:EE_|AS8PR10MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: b4be85b3-ff11-4ba4-8d9c-08df51decb2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|7416014|376014|36860700016|1800799024|4143699003|22082099003|18002099003|921020|56012099006|10067099003|11063799006|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	pb03aJIBxw2HXROr5Z010e1NA8OkXZPDk49PmcQa4wWoGzCofZ7Oq8xJgx9EvDdqaaQ9JRY4tcwXDQEXnWPFipsFrFttVUmGsf7sxU0j/HRxpyxF4hiFELhhhkW0sIbNkMHVk2iAGhAzBUqjdDnhRhyxkOAmLR7M9XqYYBbAtxQSSTKFDnfaToFnLs0lBPvDr/UJBx6927AA34sBak9WH4MOI924GqSJh5nq7XRsd7seSC4fCmyCuVIwt+jap06vjB61eOQ/rdCCP3jC58ZO89xWnIYilC9Gq+ampsa58cTzKOaGiMzqqYiwVryQCJyMvqvOzNiazTapSdO274rNvFLXC+0lalufPbRyozSeeev52LIdTpeCKJAQQLwvYENAdnktXK9A/xt9p128CMdxQYj33ABT0veHv4Ei0MhT6JqN3389yWFq5rl77/2tXxI9XSFlu080jfQerapaibW47ujEOFEweFyVx1hpyU3y2ljLPcPCzLtGanKL402A1rtk0A4Y3s1M3Bwoz542nisRz1MCbrH1TnvXTjTAT8XuEFza/beFeVPF/BZ48aUTI7RrOl3dDIeC7UwaDSStowHtqPkOR9ZH/5GWpy5pIl4qSiA3YwPRl1vTnfBVyyP8bM7pHWlJO9vpPtxQh2pyQ3hw038GLbr0NJTrFqqIpa1zUtI50+9h8z/xVt6l8PlB5rCjFBqXgRDzhaYqBQUEEWtyL96m2jP06DmW16/SnO5zm/0/BwL2e9kM0QJVRRgsed7k
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(376014)(36860700016)(1800799024)(4143699003)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(11063799006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	X0YL9EhxfVvaueZVNMoHRl551h+/Rb7Co4K0lBcjbjOSdt5re4VG4kyqsTr0OZcxJr1nl5KsWuANs0cc7rnFIORhUEa4baYREeZLh50fnfzIdA6Y8Z9tnJWurKcjuUqeAD7MjawiNGsg97LEScgdlnko6DmOUadTWUTec0shSlU1ULhS+RfUXOBCJKhF26TIrPlCRHlzFk1EswNaSuTEYY7GpRv/RGuAqlKX9rYBku96LjL4n6Y9r5j6G105volH9u38xSk33qJmSxzkjJJ56wYMZQ3uzmR+w6MQJ6lxOiA4pMXfj2MwoWAg83FPw3aFZSXTxH9uV7INCua/9ookkZSX83KXPuXgeLLPrmEqxSUQigbjcryWj3qkNxR1VOhQ45apNWBuuLepozJDX3fsFnYtXd/GEyjIBOn7KnUHr6Ach1CPHHOpcB+tbvGxeqlE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:15:44.2290
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4be85b3-ff11-4ba4-8d9c-08df51decb2e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7374

Hi Andreas

On 11/25/26 12:37, Andreas Kemnade wrote:
> Reset is active low. It is apparently set to active high to work around
> a driver bug but not to indicate an additional inverter in the signal
> path. Correcly describe the hardware.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
>   arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> index 518c269a1dba1..6342a6e757c12 100644
> --- a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> +++ b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> @@ -35,7 +35,7 @@ &dsi {
>   	bridge@0 {
>   		compatible = "toshiba,tc358762";
>   		reg = <0>;
> -		reset-gpios = <&attiny 0 GPIO_ACTIVE_HIGH>;
> +		reset-gpios = <&attiny 0 GPIO_ACTIVE_LOW>;
>   		vddc-supply = <&attiny>;
>   		status = "okay";
>   
> 

What are the changes since v1 ? As Sashiko mentions, it looks like a fix.

regards
Alex
