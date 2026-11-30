Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796023807;
	b=sEpdN4Bal6A5VQ8kAYidRLMfXNzSOP8gwTKfO6eCpf6VaUsJ9mQ5XTqzXPY4U5SsaWGR
	 H8s7xji1TFVIYLHJopCeTo84BOHnJoWsJkeZ8yKu8wPH2hjyQ1TBWlmk+u/QeIq1kHP8o
	 aHWP1RXJLIi0VBJQlyaI2l2Mlu9hMa5EXsLXzkjgCZifoZ7soXjOyzIZ2N9k6wY40ny23
	 1WQSfXDomfdbmf5CI/KKUZEpGJ2rKdY1H7DAjIUHGYM2qDgkea1rz+kOmYQ8m1VxGNIJf
	 xIo2Lm0UdxEKlHQq4Cjeo+7p1blZK4eZm9dMnUISwp3nnyRW80mBm2ilFYBBPesJ7iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023807;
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
	bh=lnHvcoGQX6CqRUx+XMJ0gV0vHJrw6H+umAa2tOSAD2c=;
	b=drWXlRsD42RGJeGZKXQnrNoABR1rnyMaAbsnW0MhaPINh/2OgZLr1tGjbhKwQTl008Ar
	 RsJOSJKP14digAELyBOlysa0BsFRBhbj9doskSwExZzU25WHRNulSY+LeG9izMs3utZDq
	 yILxaXhKSNF73M1Hwt3b9DMUanhk2SZbKbprgpSIRjk376KB6gVQl0fu1z5upxBI+JF5k
	 /o48KZALmM6nqoyzX71J0/pcxkZfgwnQA0L+cTTLQhdQ8XRtRKsiagUkjk7OwMXE73Ls0
	 X6l1DvfjuBvfj3KemEdU2brnHLtB/AgvAdkhNmVLwf6kT304xG8PbbB76BywLk4esBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kUvPvWIP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.59
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011059.outbound.protection.outlook.com [52.101.65.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFFA606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 07:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kUvPvWIP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6ZzaWGpfe6KgozcEJChNZ8WCx/wWvVzXIJ9Ob9rMMGw4kPafEmPE2yQTcetDM/C+cqVhxDyF154ov3mM0CXs14j8RTHAXwzknpQ1toaRFU2YBqgezfyTovfkubNGGRgqbHld4X1QnRZhGBWRWUe/ghKZbYhLI6HDEwslOs5jX/ZpKeQFWtAkw5tuZpvA6cGHzbs7l1yjClHLM7HN+H6yvYIoKo1FLiiTvxkIy2yBxiVkZqDvZoLURV5T/BaM1Cd8k4Pa6PuuUiSRRjlKIbBH6D9sDJWojvCqMbkBnYI3vqCXGDMQxWRG+jJE69z3AP9KhwbN8JKAzJ+0NZFl3qReg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lnHvcoGQX6CqRUx+XMJ0gV0vHJrw6H+umAa2tOSAD2c=;
 b=r2eP6qBmFPN6XAYpaOs9b9d7OBGnH/9tWGTzaU+46eWME+Fj80bBrlp/JXE+oeEAFdIhhMpX96l8m1DOADJTKD7CJLJR15Q1s5EYjAaQfY6pB03auFf3rB2NlSQU2Tgu1D0PZ7BvUI+xe9BrFY8H2LrfoMYj6/8pmZETPMqZTZvPwJNOwW0Gei6nvKlsgkYie67unhaJaYxAmJbzl3MINSx/bUvXCW8ffeGM1FK64ZiAjLGCYBnmgSVWDAl1PL9jAe9aBbDqNMJHTkdG9rnUN7aDBhs4Q+u92czQExQ8aiW4wLT8vXieWXsjf3h5cB+3RBKJRmSgjneep/jngvqXkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=mail.sdu.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lnHvcoGQX6CqRUx+XMJ0gV0vHJrw6H+umAa2tOSAD2c=;
 b=kUvPvWIPGa/npE3yzHzFaTaQ3racqRuGYsKWfh9PyvTtxt0BnpwPJoY9aIC6AGBBBeZv8/WyU/vywRIyag7P4QEh6tojaZLPKdd0CFziCNQLFW9Y2um441R8YvbhIhLHA9sy5HA8QkFfuP1lrjSiv1x9Ls/6cutmaJKuaabtrf4ZHJOer5LL4zsnghqzqa5HY904a6EatlubSlJ6CwZLt8nnTfujC/MAhtOJAqOZQ3VZvt3G4jNH0cEMBBfDIUOcjvmOQca/ymQA47p3mmAG3p/weSwMFNtz23D9Pb94DIrxAy/xoo3Z/sEYGPMnWXO4VdgDKwghAIF9EO96NdI7/Q==
Received: from PAZP264CA0090.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fa::17)
 by PAVPR10MB7137.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:315::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Mon, 30 Nov
 2026 07:29:59 +0000
Received: from ZR1PEPF0000E6B9.eurprd07.prod.outlook.com
 (2603:10a6:102:1fa:cafe::41) by PAZP264CA0090.outlook.office365.com
 (2603:10a6:102:1fa::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:29:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6B9.mail.protection.outlook.com (10.167.241.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:29:58 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:31:03 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:29:57 +0100
Message-ID: <f0907722-4978-4a57-b90e-ab56a0514cc9@foss.st.com>
Date: Mon, 30 Nov 2026 08:29:49 +0100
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
Subject: Re: [PATCH] pinctrl: st: Remove the GPIO banks on teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, <linusw@kernel.org>,
	<srini@kernel.org>, <broonie@linaro.org>
CC: <linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>,
	<liguangshuo@mail.sdu.edu.cn>
References: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B9:EE_|PAVPR10MB7137:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b22dec3-a5fa-41b0-d6bc-08df4eb3bcc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|22082099003|18002099003|56012099006|11063799006|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FmUQ2RuHUzSO7gvJL49t8PKs3uJAJKB0bDwd/D2IiOkfb5Nzzig9trd9pPNbdkCmgVAmiPKC/jVBILI6kHjpBN7/bcki67tTqb7joueUyLu1I6nKEioui/rYNhGo0ovog4a6TJ9QIeTzQf8wTsm9ZqJ5E3rPY+RrIk39PFIpKNXk6FNIeaCS9+sX/XEz6WCL+Ib9ZbN4149cyNuGszUTs1UtgdU3zmajmM8awlFHYhCpfWjsl7ipshUa3YaRoK3NOhqGwl/OtXPauT4MJjtFOQPjpCDYXomMj2gUv0zv55cbhP95Yz9jJxGI/K657ImfVzw0NmufqWv42ezNzPQo0CjpS1/6Apq6lccWn/UKim0IN/KooXQqXBHr5Th2PLV+8eyRMXQhmUlE+XIPAAHmRCY4NdHnnjVt3wHIdLaCRPR8Xh1M37JpnRyEHCSZgBGZX7TqOpBmdlfmezx2BPipVShgyCbjGKfGblnBTfnAylHQ3/7pX3x2pBtPTUGjMglVJewwLDdXLMlANQ4rCAD96FN+Nqf2FAxCQjjV+NYv1y4+tBfTyb0szUJwWqI46w/97dt/Hax9+dEt1F1oCWgMNYOVxxLp6yFbFl8dJuIbZ4NwfA5s4SAbe0P887zwJgl2p10Mg+HFTDG5P/hmDBReb44k3MzU/hH8P6MFGLLxo/0EgqcaE3lIhWZrhOkzHa36Ric9Mo7WIhhAzR1M796Tsw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(22082099003)(18002099003)(56012099006)(11063799006)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7z6phH+LQH2xB/KK5VhPd09EgvWEemZldSxQepIfkTGVZThk5yigpX60ptx6VdiO2c6crIy/V7l+USaSpX+OmPC5UdTyJFVkWAXPDCsmqlPj7KbdwUTlUA9W85+5a+gdtbHwIPnwlBOvzWM2bOfkHEnvDmT4MqhsKr+HkZ3AOIvuKU1uH/do5S5QEmGE7jt7O3FJGCj0ODW1zxBdpzRXoW0wqEnsXCLeaIbXECo2WwxLTKjH67LMY/eNlr49f/I6xxwizL7TXbI60b1G6x0ayDoZKUAtuXuQs5KEdEziZ40TPazlrl0z89mTDf874YdVmHXL5nQHrHeBGB1+AXBozuGB5jbYgnTWDVeV6uK3XHOcmYg00kRTvldzJYtM9P2XYf5DjB2CL6qhbJmkctwDTniMfSMAxUXVDkqNqV25rANJ5b6NXfD3sXO0o6mrdK7p
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:29:58.2813
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b22dec3-a5fa-41b0-d6bc-08df4eb3bcc5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B9.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7137



On 11/29/26 10:47, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Each bank publishes a GPIO chip backed by managed storage. A later
> probe failure or driver removal frees that storage with the chip
> still registered. Manage each GPIO registration with the device.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 701016c0cba5 ("pinctrl: st: Add pinctrl and pinconf support.")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/pinctrl/pinctrl-st.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
> index dc23599764e2..6886fcb37977 100644
> --- a/drivers/pinctrl/pinctrl-st.c
> +++ b/drivers/pinctrl/pinctrl-st.c
> @@ -1565,7 +1565,7 @@ static int st_gpiolib_register_bank(struct st_pinctrl *info,
>  	}
>  
>  skip_irq:
> -	err  = gpiochip_add_data(&bank->gpio_chip, bank);
> +	err = devm_gpiochip_add_data(dev, &bank->gpio_chip, bank);
>  	if (err)
>  		return dev_err_probe(dev, err, "Failed to add gpiochip(%d)!\n", bank_num);
>  	dev_info(dev, "%s bank added.\n", range->name);
> 
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5


Hi Tian

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
