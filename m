Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627781;
	b=KgsejX6oP6vnAVRz9MH+nFW1SXrZcmgrcf41039PBowHnWljtsTl9ULn3k4yUfDobK0E
	 Jw+dd2fK9u+bb1HrJIHO+1vo4ucCSS3LlLsW6DYKMBMtR6RorxNgJdFTPN8GMSrK/fPz0
	 Q/jDEmJo14If4/UYFgyW/kvOQ4IDY6NC4ZVKYdmTazTJZRaBLpyJn2c9eAqrGOxl1Tz3P
	 khpJWjMTb557gij3hOdGmpqoHXHyDXCutT3QNAvTwM/v7wr5tc7pTgEalHOtDgIyRH7cq
	 hOUgArp6M94eglOGsHtkqBxXnj/ionurvg86M5oFar5CDcZXevNvPyoG97WHSxTQirw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627781;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=sGo9iI6aUrIJhGdy/EpfAxIqLfTYg6ttJi7vJfCZXZk=;
	b=Ilr7Y17/lPDXJlLYQLppn9Hnm7uYz0bFJtWi3xbAD6YIg1ScdCKD7fC5sKjDUZKtd/d6
	 1kL/GcZUrIFx+rGvyWZBFQZvGNXNy5DukM7CfsJeOAQthuunZ2DhnGgsqe8UmeovczDvl
	 bMZaxYY/wgwP3b36LH5zpX6aTOInmj7bgq5khJg2Web6wOYfhWCaRcHxN4HxeCoPwY1TX
	 GeI8yej3g8ihsT0TzrKB63uVy9Aaa7HGanLzBYOfhvLXruEJa9kMfD9SoyQlRufJaFDja
	 QVBPvD6j7bh0q0PSd+U1YK5URFTJvmpVXensTktK69MP+0vU6zChfmbhiO8qkstsPUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a2O+xJX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013001.outbound.protection.outlook.com [40.93.196.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A117E606A31D;
	Mon,  7 Dec 2026 07:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A117E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a2O+xJX3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=beuci/toH87sqKiU/bGDJz0bdehkyTU2VJdVf1NhBLKiSo5suCUyGfgt/2ceeNkHkHxqvVegDRZCSsbyrxBAPP0COUAwC7qEkwpuylpAqxocfYsyElc2IIRDZe9Ri80pa9pN5HG0d72ozOa4cGu+Dlby1ftjwMUJ6yGJL1O0CQK2DcGh+QyJ1ok9GT3RsLS/rVJnMqz26qPnQfbLbI4lKS9u7IX+S8dRcpt53kriXbhw+m3AB5j+K/uO8uB0oYXNRKFDiGRVqzDGZYwBAzSL7FS77E3RMqssCKbNdnTiZhnAsoah+VnadzWN5j/txBJ5Eq9t+sm3hw07QlVUU0Bglg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGo9iI6aUrIJhGdy/EpfAxIqLfTYg6ttJi7vJfCZXZk=;
 b=quad/eXE+wl6FlGnT3p9fW2joJQ2ni+QJiGfK/Lb9qKwjJwvBZxFFx/XQrumID5xy9nVIVzfM8IuHfEIk+NmPqd+bZ2jZcU+snn3cbf9HjnIsprKKSdGmSze1WE9AeNEXUPWOJ7hBjMSy2RfOmF8uVYOEysFMQhJJXb3ti4kn1yIbmIw3LY0tNySKyyTf8/HLPKQzDp9NyBmpykhpHZQ7mJ8W2q1yLlgbkQQ3dUGHiohyKiw9N2kvxSg8xOmv0nrKzk7j88o1KcPn/wwWnG6fPlZx06Jp/6ia/8WwhyNaA7SuRaY0frT9ztDKc689wSpeoyIiTOOhPLgze8sMMPV2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sGo9iI6aUrIJhGdy/EpfAxIqLfTYg6ttJi7vJfCZXZk=;
 b=a2O+xJX3g1IqJaoW9qaELr+fuSLhWFGz2m9FI9W6C69wSjoInoO8fzTdtSeHxpVwfKiixj3nIf0imAIsGWI9IUxISMD1KUZD+bHwP363a0FUE5o9eOv1e41zDbtmQQXDRvtBBowYTNFXHe72nr2CDSOsLrlhzdb0oVGqId6BtJg=
Received: from LV3P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:234::18)
 by LV3PR12MB9095.namprd12.prod.outlook.com (2603:10b6:408:1a6::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 07:16:16 +0000
Received: from BN3PEPF00022BC4.namprd05.prod.outlook.com
 (2603:10b6:408:234:cafe::8f) by LV3P220CA0009.outlook.office365.com
 (2603:10b6:408:234::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 07:16:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BC4.mail.protection.outlook.com (10.167.248.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 07:16:15 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 01:16:15 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 01:16:15 -0600
Received: from xhdvtandra50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 01:16:11 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Date: Mon, 7 Dec 2026 12:45:59 +0530
Subject: [PATCH 2/3] gpio: zynq: Skip register accesses of unused banks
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
Message-ID: <20261207-gpio-versal2-v1-2-6339011e1fc5@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC4:EE_|LV3PR12MB9095:EE_
X-MS-Office365-Filtering-Correlation-Id: 064ad56e-2078-42d0-88f0-08df5431fb89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|22082099003|261028144727099003|261022105027099003|56012099006|261021121427099003|261026140227099003|261102123227099003|10067099003|18002099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JV3Oalsw/EYjKnZgLGCo4rqRm/CiqyUybQ+rE8pjK44xnJKc4k/+EwkXGxM1Tl7ZTKWPlFj24Z+fuN8yeH6ay6pSLPaUZVEKQQikY7S1yMKZLAM88fFMQvQuA2omTy5FASIyir7G0YxCvVJr+vcJB0b3fphS1IW5sQiqA3jas3Ot79NBUzVz1YTOGCM6Avy6UaeXrq4BO4GQwArPwhLxjkkiZuhFOZiHacDQgpXWTe7JuFnG7ypG7+Gu4AMRaD8znyGCh846N2lknCR/KQn1Z/y+MfKj+Cq0rQ1yomWTNZCNfmomPOQqrDMtUsh38H2HyrQGfWFH7jshN+6ZlS2/XBtdpprWjYPgMhEuogAQYDeEyofeN3roHdH3aabwBQVps8Wz/PPbleNMFKND0i7hbrFAHI1ue7X8xTtBjAuoXeDCWrI7y+3JGomEKLKRbC1+epsOnOcKlQAWlFbMELvuLlZabgHnSD6knXf2JSWVt8MzjCUgRRELJXLrz+HzmnJyLeq25pPLKxT7bXuqsC8zEU0iQNCDKhPCip1eGc3jtwS6IpUjZw7n6HxnKLHFF4HyIqSHinhtZoCGHWvREU6L9HpHD5m7MwILWrOOPbIfHSQCb9reboq/NaDLV0Ikpci/fQToI2R63eXx4jbjhqPPt6JW8905aPc2Sfaxy3rf4TEC2FloGGg6vGnnJSrNa/ZzWu4DLyE1ZJGn1F8BqH+ueQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(22082099003)(261028144727099003)(261022105027099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003)(18002099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ftWArTlTnaZBYYO3lPcz7pODStzcenlosTdF3GrOcOGcdTNkTIdpZuEoo0jcNnaO6rlw1/WvHcKm8PcfV9ThnJOVEutJSWtMGQsJ3VDuwx/lMN0aUd/pXlB+qAcirMQaXSirL269aNRXbG/EMvZ5SH4E2pFmsY4NXLrYEIgbFZbw8bQ+snrCnrqBAbXzxhhBSXvX0nLb4rk7UnlMLjkn8LvVAnl0qnn/TKDwP9vUH3CqML92wUxiRDdufcHX49K4RI+YVVCmdVsR4oYw9zMCfHN8q/DtWVkWRTmsW3CdCjEHl5GCbv/3L3lTfwRGOzmiCrmxfhk4AcGCZDBm7H0teD4O7egAdHIwpxrtC/ijtu1Erzg5h6pWxapAL3ZqLQIbgfJWLjjLFpW+p+8UDkK13Zui+CynQWz6Pb4xWUaqkWuPljhX++zPY5bGvMY2/QQp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:16:15.9733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 064ad56e-2078-42d0-88f0-08df5431fb89
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9095

Some controllers implement only some of the bank indices below
max_bank, while the loops over all banks read and write the registers
of every index. The Versal quirk skips a fixed number of indices after
bank 0, so it cannot describe other layouts.

Add GPIO_QUIRK_SPARSE_BANKS, which skips banks with an empty pin range
in the bank loops: the pin lookup, the interrupt handler, the context
save and restore, and the interrupt disable in probe. No platform data
use it yet and the GPIO numbering is unchanged.

Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
 drivers/gpio/gpio-zynq.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpio/gpio-zynq.c b/drivers/gpio/gpio-zynq.c
index 365c4fcf6d02..78c99dc35c63 100644
--- a/drivers/gpio/gpio-zynq.c
+++ b/drivers/gpio/gpio-zynq.c
@@ -101,6 +101,7 @@
 #define ZYNQ_GPIO_QUIRK_IS_ZYNQ	BIT(0)
 #define GPIO_QUIRK_DATA_RO_BUG	BIT(1)
 #define GPIO_QUIRK_VERSAL	BIT(2)
+#define GPIO_QUIRK_SPARSE_BANKS	BIT(3)
 
 struct gpio_regs {
 	u32 datamsw[ZYNQMP_GPIO_MAX_BANK];
@@ -177,6 +178,26 @@ static int gpio_data_ro_bug(struct zynq_gpio *gpio)
 	return !!(gpio->p_data->quirks & GPIO_QUIRK_DATA_RO_BUG);
 }
 
+/**
+ * zynq_gpio_bank_used - Check whether a hardware bank is implemented
+ * @p_data:	platform data of the gpio controller
+ * @bank:	hardware bank index
+ *
+ * Controllers flagged with GPIO_QUIRK_SPARSE_BANKS implement only some of the
+ * bank indices below max_bank. A bank with an empty pin range is not
+ * implemented and its registers must not be accessed.
+ *
+ * Return: true if the bank can be accessed.
+ */
+static inline bool zynq_gpio_bank_used(const struct zynq_platform_data *p_data,
+				       unsigned int bank)
+{
+	if (!(p_data->quirks & GPIO_QUIRK_SPARSE_BANKS))
+		return true;
+
+	return p_data->bank_max[bank] > p_data->bank_min[bank];
+}
+
 /**
  * zynq_gpio_get_bank_pin - Get the bank number and pin number within that bank
  * for a given pin in the GPIO device
@@ -197,6 +218,8 @@ static inline void zynq_gpio_get_bank_pin(unsigned int pin_num,
 	int bank;
 
 	for (bank = 0; bank < gpio->p_data->max_bank; bank++) {
+		if (!zynq_gpio_bank_used(gpio->p_data, bank))
+			continue;
 		if ((pin_num >= gpio->p_data->bank_min[bank]) &&
 		    (pin_num <= gpio->p_data->bank_max[bank])) {
 			*bank_num = bank;
@@ -662,6 +685,8 @@ static void zynq_gpio_irqhandler(struct irq_desc *desc)
 	chained_irq_enter(irqchip, desc);
 
 	for (bank_num = 0; bank_num < gpio->p_data->max_bank; bank_num++) {
+		if (!zynq_gpio_bank_used(gpio->p_data, bank_num))
+			continue;
 		int_sts = readl_relaxed(gpio->base_addr +
 					ZYNQ_GPIO_INTSTS_OFFSET(bank_num));
 		int_enb = readl_relaxed(gpio->base_addr +
@@ -679,6 +704,8 @@ static void zynq_gpio_save_context(struct zynq_gpio *gpio)
 	unsigned int bank_num;
 
 	for (bank_num = 0; bank_num < gpio->p_data->max_bank; bank_num++) {
+		if (!zynq_gpio_bank_used(gpio->p_data, bank_num))
+			continue;
 		gpio->context.datalsw[bank_num] =
 				readl_relaxed(gpio->base_addr +
 				ZYNQ_GPIO_DATA_LSW_OFFSET(bank_num));
@@ -708,6 +735,8 @@ static void zynq_gpio_restore_context(struct zynq_gpio *gpio)
 	unsigned int bank_num;
 
 	for (bank_num = 0; bank_num < gpio->p_data->max_bank; bank_num++) {
+		if (!zynq_gpio_bank_used(gpio->p_data, bank_num))
+			continue;
 		writel_relaxed(ZYNQ_GPIO_IXR_DISABLE_ALL, gpio->base_addr +
 				ZYNQ_GPIO_INTDIS_OFFSET(bank_num));
 		writel_relaxed(gpio->context.datalsw[bank_num],
@@ -957,6 +986,8 @@ static int zynq_gpio_probe(struct platform_device *pdev)
 
 	/* disable interrupts for all banks */
 	for (bank_num = 0; bank_num < gpio->p_data->max_bank; bank_num++) {
+		if (!zynq_gpio_bank_used(gpio->p_data, bank_num))
+			continue;
 		writel_relaxed(ZYNQ_GPIO_IXR_DISABLE_ALL, gpio->base_addr +
 			       ZYNQ_GPIO_INTDIS_OFFSET(bank_num));
 		if (gpio->p_data->quirks & GPIO_QUIRK_VERSAL)

-- 
2.43.7

