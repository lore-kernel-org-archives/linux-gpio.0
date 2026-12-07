Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627785;
	b=Lh0GTGmnXFsNcCEKQfTDX2RJDPfCcoYLR3B91fd9071XqCX1Lze19JpQoW4yr7Pi9Vam
	 od1p3/ymB19hH+1h+Rhw+jScFvYv7yrcdAE4nEA9lCF+8dgWvpFlcwllQaPdU9MX4SK75
	 86C2hvqI3Jb1EZXPFCVz4RFMkuXMBPKMwveUM13xPn6p0oojQPzgowYb7VI/Bdb6XVoti
	 rr5rIwPUGY9cdqMOKrZFJiBGy8A3QVUesbfm2GKtRirJgGrs6QxicqZINF8lhBXc7U4N1
	 yunriIyV9KYAnH4FHmu1X8m0/1EXUdPaPFeCbTaxFHgjEgeXPsPvAIKdw5JAb/RKC1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627785;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=vXYriUuxYVINDf8LGzxsC/7I+Kk4nQlBHajNQv303+s=;
	b=l5hqB5lNgOLAI20VPHK27BuFe1bj1E2eH3VkKEVpoc5UH3mt8kKidDd4ssXiRM9fC4Yq
	 5wkv//OEItZUZLNB6A7DK8esxSX0hy1smoKjmjnYrSm/DPzReA9GF9gk4C6KqeseU9WmA
	 PfUM66pzga4p0pCCKMtuT8w8YkAM56xVB78XFp/qosxGyBjD6jCp6SLB3dqXGCmLdKz++
	 ljU2P01LsdzvslU0/o783bCCzv7QQuBlcWA7BaTHFqKJruuqhCm5pDJimhI3AR476gzcS
	 w6S9Gxe73hnk/aqwBoCtgzcLuXg+FFeI5jyNeceD7pE30yAk/PDcn+qG1ihs6XRJ2TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="R/Fw0equ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012052.outbound.protection.outlook.com [40.107.200.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E095606A321;
	Mon,  7 Dec 2026 07:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E095606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=R/Fw0equ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RVzvo5vEJ0z3ly3aqORp05q+u5FTijcpXGPc5JQx7+sTaeF9zxVv3iIgLR+rW4mTnTPch6fH5xfGxL/+30BNPazUbwut8svUUyIGJHpbXhyxU/leNnkn3corTHn5Kj4Tu+7Bx4X5FeHgHpD3HjX0WbvPTuQFWG0Av/6cbtHmg/fZdN+MdKr4WYbhyqKO3XSHUarZd84ZSpQY88odUmCwFGdW/gMfQXVVbg/UyJ2N0ThQamW1FyREtnoICt7wRcg3NhYb+LDfsSQ8F7kLZJK5vD0SBROaGUK7AkTGT/GIo4TgeGFufg9vevT22hD4kDyMEMfXxbPzOTx+x8L8yTTrKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vXYriUuxYVINDf8LGzxsC/7I+Kk4nQlBHajNQv303+s=;
 b=Ftwujigpo2VLiJdqhFq6CPn9co9HyeEXMpTrbt3tHAM1jlA7PsUDszEa4g6aCW1+7AOLtycwidsbNZicgGjzJOUYWnS5s6tkKOdwFUSW86FpJO8BT66PsJfCWEbduq4LDcJ2/ijO41eBErbTgnuhu/uRmArf1TQ1kUA9pTed0lbJAOlcY/lbfGMbRzUNz9YcBBwW9VGq4jfxjVdwcWg48qj1zG2x4JWjnqojo3ZCeMQNOBHCQUGhf864TGoY+bRswGLl+fbDj5VoVn0WmoWfGig/PgL/04ydtMvu7H4+QE20WoxGWlUl3WFnJ4q0lHj4etL1b0jmWaEEmpTFQG9yFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vXYriUuxYVINDf8LGzxsC/7I+Kk4nQlBHajNQv303+s=;
 b=R/Fw0equSFbZflpoN6vWd3xF+OK8rZGdRthfRkxKlfNGCx69GbBkLehrClUQkork/xxUieCE6JYiQABygsWd/vKbln0Sk8F9eco4L/PWJ2PFLFLqTcjHtERMI8ji6Piy5bW5iboidQlJcliagkYbVMlR5ijKbAOn3UseuHEbzlg=
Received: from BN9PR03CA0459.namprd03.prod.outlook.com (2603:10b6:408:139::14)
 by CY8PR12MB8195.namprd12.prod.outlook.com (2603:10b6:930:77::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:16:19 +0000
Received: from BN3PEPF00022BC7.namprd05.prod.outlook.com
 (2603:10b6:408:139:cafe::33) by BN9PR03CA0459.outlook.office365.com
 (2603:10b6:408:139::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 07:16:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BC7.mail.protection.outlook.com (10.167.248.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 07:16:19 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 01:16:18 -0600
Received: from xhdvtandra50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 01:16:15 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Date: Mon, 7 Dec 2026 12:46:00 +0530
Subject: [PATCH 3/3] gpio: zynq: Add Versal Gen 2 support for GPIO
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli
	<srinivas.neeli@amd.com>, Michal Simek <michal.simek@amd.com>, Linus Walleij
	<linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <git@amd.com>, Vasantha Likitha T
	<vasanthalikitha.tandra@amd.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC7:EE_|CY8PR12MB8195:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e60ee3e-3788-43a7-7c9b-08df5431fd92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	3cdZeKU6T86o+T2IypBwz1r/5bRSw11hmZHWOPcwwi0qOYhH1eBXK+6cylnywidsw04o6OiCWXFeR+z0yxrFhfXOMUBrVS9p6HdKGTtQY2dGALdf49v2Bg7P/Xhlukeh4bbClTGS2s2Qm4w21tbRMQOc4eIpcBR5WkCZMM+urwXVyAOQGHPLL1RqjxyIxVBSimNwT3SXWa8uizK2ctXyTptzU2ZqcnxXNX2vI3zYgOk9DcZgQN4f14y60AUhC6Qm6Pd2GfKSUj7M9GRykuHxEBMurPKu1UmSt1OvptArnsc2PKn7UImO5VgX8F+aGUa9Ti48soyHuVTX4jybLNbNsKDSu3qvDc4Mq/axRhOrH04bjm9zc85M1A18HvWOcrNq5mxvVQR2NroaVPColh2cAWmcEqHjOI5Kzl3yI5ysPDd7+DmX8NB7R1vo+QsBchZ/lgUhub6qEHJgfdEJ9ZQTpPRiAaRQfmk3o2Iw53Fa2O8LYoTfuyEEXNcwF/WmtM7equkTr9yhsBsrYRSGe5CDyBSbj3Vl1o/Y0UBPDG5YhBEzXIIGkfTV8ohETLVkb8l4vVo4DfR5/MBxOR7WDd+t5pU1X788sHeKqwK7ldNsJTWfbKcXHnF0M8RlK+cEhSUF2ksogx+pDk9fCVrMOA7lhjL1Xodt+RBdbGyhLEfNybElz+ATHQDG6w1hlc8DnN8f
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	X34bSVAFNfEhmK4PHSSPh73yQr+R0M2D36NQBd5Bi+G2r2oGrCWxQWS8GfRpJDVQja/s1kZJfkOFMZbBV6wyES5H1MCSSfL4RSyE0sLgxeKJgfgAk4weA0wXASmincnh9/TM+KOdtZn589HcmxsUcfm4S21g69A47e00wg2o83FyY1Gy9QgiaAsAA4fhbZj2FBife82PBnE3wf14inTNaTCYiN/asrqjbhikXVuiGJHjgrfQ1Xg/s2kUlkkcPIvkppBUf3MTzKRIufNN2wsFflie8DSGZfmxhjf1c/WdfRhoh8hNCk06yg7lYs9So5r+9zofaVLl6AC/rywUk53oPsdsjO7/FoLwK1SaERbYnYW48AUR3JTelSGEcMuVsotyfaRXhCAhpCj6vBWTBrYphMCVz2cDhyy/7TAUoGy6Bbj+Gka1vfbKYDtvarU71mLo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:16:19.3834
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e60ee3e-3788-43a7-7c9b-08df5431fd92
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8195

The LPD GPIO controller of Versal Gen 2 implements the hardware banks 0
(MIO), 3 and 4 (both EMIO), giving 90 GPIOs. Banks 1 and 2 are not
implemented, so use GPIO_QUIRK_SPARSE_BANKS to skip them. Add the
amd,versal2-gpio-1.0 compatible string for it.

Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
 drivers/gpio/gpio-zynq.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpio/gpio-zynq.c b/drivers/gpio/gpio-zynq.c
index 78c99dc35c63..fd0755102a5c 100644
--- a/drivers/gpio/gpio-zynq.c
+++ b/drivers/gpio/gpio-zynq.c
@@ -23,6 +23,7 @@
 #define ZYNQ_GPIO_MAX_BANK	4
 #define ZYNQMP_GPIO_MAX_BANK	6
 #define VERSAL_GPIO_MAX_BANK	4
+#define VERSAL2_GPIO_MAX_BANK	5
 #define PMC_GPIO_MAX_BANK	5
 #define VERSAL_UNUSED_BANKS	2
 #define EIO_GPIO_MAX_BANK	2
@@ -861,6 +862,19 @@ static const struct zynq_platform_data versal_gpio_def = {
 	.bank_max[3] = 57, /* Bank 3 is connected to FMIOs (32 pins) */
 };
 
+static const struct zynq_platform_data versal2_gpio_def = {
+	.label = "versal2_gpio",
+	.quirks = GPIO_QUIRK_SPARSE_BANKS,
+	.ngpio = 90,
+	.max_bank = VERSAL2_GPIO_MAX_BANK,
+	.bank_min[0] = 0,
+	.bank_max[0] = 25, /* 0 to 25 are connected to MIOs (26 pins) */
+	.bank_min[3] = 26,
+	.bank_max[3] = 57, /* Bank 3 is connected to EMIOs (32 pins) */
+	.bank_min[4] = 58,
+	.bank_max[4] = 89, /* Bank 4 is connected to EMIOs (32 pins) */
+};
+
 static const struct zynq_platform_data pmc_gpio_def = {
 	.label = "pmc_gpio",
 	.ngpio = 116,
@@ -913,6 +927,7 @@ static const struct of_device_id zynq_gpio_of_match[] = {
 	{ .compatible = "xlnx,zynq-gpio-1.0", .data = &zynq_gpio_def },
 	{ .compatible = "xlnx,zynqmp-gpio-1.0", .data = &zynqmp_gpio_def },
 	{ .compatible = "xlnx,versal-gpio-1.0", .data = &versal_gpio_def },
+	{ .compatible = "amd,versal2-gpio-1.0", .data = &versal2_gpio_def },
 	{ .compatible = "xlnx,pmc-gpio-1.0", .data = &pmc_gpio_def },
 	{ .compatible = "xlnx,eio-gpio-1.0", .data = &eio_gpio_def },
 	{ /* end of table */ }

-- 
2.43.7

