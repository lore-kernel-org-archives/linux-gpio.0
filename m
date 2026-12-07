Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627775;
	b=qtX4zdplRTNBMcQdCXKM8vWa9Z9sxj0o/Hj1I1giB5jua9XDAQjwPZ1sRxgoQdsXmKQO
	 SqRp8zAjA+OpouPkz1bUJrAUj7bOcjWs96FASx73dy+rhtlDO+hVdCJv2ftskEYQn1A+Z
	 dzscl7oaYHXe+P+O/NrqQ6QCKaVSOTJLuqhITgtf/1LBIafaQm2WF79djuaa3XE1VeuhP
	 T7wljb/Dvu+7XnU8lAXwX3LdlROsA3bI7mETnzmpOUicUFs/5teFiQjTXhI25COiacvFp
	 TcpNgTL4fFZ83nskvFEv9mTEf9LiEX8CQgLRYXL0nBY7oLkzSuHOmke2oOOZjsFDp6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627775;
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
	bh=lPnJ/pP4YOwUwLpokG+D2RUQO/Q6mBH6tRNBsgCpU6A=;
	b=k32vb6MP5JDABPQ8P5aQc9ql3AjpM243ov6Lyg65sFJBOgYYpQZlBDyxjwEXKJRDs4Ke
	 aVOqvl8M+elDEM4J653MJcUXEdHukgkxiC5GmQ8dKrTGkXjfGy1TjUW8mcRHvCrqyUrZS
	 38VJy844V3HLyDy/XYqsV8olvRpCbRZusU2bXx4kgt/cMpNpRJwqNM0WR3VWNzc3n6/NW
	 q28V7jJzYn3xk+TFe4R6zFdAsh4qzBb9TjIUOJ9jr0p8G/Y3nVIarL8bueaWzi5ej9K90
	 ksDrc41e5LIEVy1jy4oWk0rpmzrRPLq/JInX6HYid5SVhAFOMSXhPq0UnlDNsqHgEDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G2ylGTti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011068.outbound.protection.outlook.com [40.93.194.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DACE606A324;
	Mon,  7 Dec 2026 07:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DACE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G2ylGTti
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9lJVqiv5QTbAlCNdXlAOctHn671tGBnhXZDDtkT6MfnFtMZO3Ig/K8kWu8MpJVe0Fd11FF9JDHtyavCRg9ZotE3AIsXIK88J47hpm++AqWAvfwVLCD68kQza73PeaHIhW1jXwFP1QnaVUQh8YQYCyoxL2An1u4yVeI3CBiFB1UVRlxArD2x51tbmM6M9pRYMA6qTSCkft8HWtoEE/3jxg/EaHM4zDenno9fjxYyetwubEBbaKsGplJ1iiJJ3yEiKyNg7qsqb2SnodU193TWUo4/VFF09f+HT/rK48N7s1rffLZnJiNItvdbZANpL8oQmTUd25iDAWGQdLsK5SoZ7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lPnJ/pP4YOwUwLpokG+D2RUQO/Q6mBH6tRNBsgCpU6A=;
 b=qJ1k+SaYUiReyGfjFVjkM9cf1vehgOq8ZfQQWswz0d7TWRteDjQohLUYpZ1y63v9njWF6kRkUD0UQT+VzHTYmCgYsfQ7+qhUt2yKQUWiaa1OxbYFp+z5urhvjYrt3yl/sRU/KEykNRlOlKMZy9PBCoM/hOCBKKOIqGZf3CVzy3qf6CV4SjZIf1W2SJqmDXU/Ouu5egEpWH8lC7/cicayNXXcT5OTklwEIvJ34ApDu+NEfBX1+qANr9fVSWJqpw3SCkVEEOXeF41bp23Iiy0WC9MdcT1SLuen/aJXh91GhQuzUGj5o35bp70lbHht9z+iGPNeAyK6zAcplA2hcFGi9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lPnJ/pP4YOwUwLpokG+D2RUQO/Q6mBH6tRNBsgCpU6A=;
 b=G2ylGTtiqFY8+ELZFAeM1TT9KeWONnXP36Sh8cZf7FQ4d3DlLdhceHrDKknMp8ij2qmyEZCs3xOfJQEk0xTLoqkZNK+E85rO1A/9E7+hKOvYr8XVVtFGKUZEZSPmcHp1DmKe2BhF0eML20IT+1zOwZda8yksRQlmo828hDmVW3E=
Received: from CH0PR13CA0039.namprd13.prod.outlook.com (2603:10b6:610:b2::14)
 by SACPR12MB220062.namprd12.prod.outlook.com (2603:10b6:806:546::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 07:16:12 +0000
Received: from BL2PEPF000352CF.namprd02.prod.outlook.com
 (2603:10b6:610:b2:cafe::c) by CH0PR13CA0039.outlook.office365.com
 (2603:10b6:610:b2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 07:16:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CF.mail.protection.outlook.com (10.167.249.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 07:16:12 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 01:16:11 -0600
Received: from xhdvtandra50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 01:16:08 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Date: Mon, 7 Dec 2026 12:45:58 +0530
Subject: [PATCH 1/3] dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO
 compatible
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
Message-ID: <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CF:EE_|SACPR12MB220062:EE_
X-MS-Office365-Filtering-Correlation-Id: 0158efd4-7e8e-4c52-1b4f-08df5431f956
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|261026121527099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261022105027099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Dgb4yoDkFipZfAZDBhvg7mh2TxaQvye5Ac0ljF3ua0t0qJfmxIY27coPFJm4tfUIvos7pG86TFh9LYu9Dg3S/hJfiSgyuMqApoL7W7j7O8G5+nAR07WMnVwKbrXJrBXsHL+jjoub2yqEO2Ccm4XMSR6c7DBX/bMdyrK0UH0pd8RYVzz2cprYN4EOaDmMkhEWQ4IflyRHroR3zbFbm3Kxgtr18sZ2X1NxxMOhCUuMiXx092iNVQyTHcdEkEU1YsyqgZS6myGfGfRar6UyL8PSDlLSncUZquwONObdo4GkoGIPrY0bohfxNqOJC38yXNRTjqDOO1qVZXOjOWyF4yNwJWpiuNxeC4jIN2/Him0YgICSb1iQ/r3fHgiOo3QjZawcpP9wCwwE1RDI5RZvobJ+pz8Lyc7XeO3n9OLjBV5zmHZBjtjp1UxGRNvqm0F22dpFgyQGFNFpn30tgo5R+z10JEjs/J/YXtjGC7DlYmgvTyKMRrRgIiXF8+8tCeO6/BVauaE0T7ZNJo87ZNe/TpVRmmDTnfSzHuF/DZd+rTTzqyZEDe20eCMgT5aUh8c30yJ2L5AqJToqsBZetCE4B010w5YrL1CLUg9mFAq1U05Boee33BQSV5MCCdE/sMOEYgasNZerQF+WufTvUNGKg01aj1HammaA8OxKN7A2L2YVVsYs9YHjTkik3VM8W+o2NVY/r5fX4JT07NYevLRNtqpWRg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261026121527099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	P/ZBy+lblkDpkqRQs9yGm1BTf6zuYzA7FZtHf5eXukfmrE7n8FeiazHyc2XYc3yvveySpvt1yiCXiCdigV5CGnlo/0XFQxaR130K956Wby1JXMl2+1mfLFoytHy2WzwiQ3PjwR9eQ0MTHk9St6Daeni4IaAb7IJZdbImavm0ezKt9D0FeNqaAAjd7NyhICKqtfbML0TB8FPuQsxvSgJVHRJOLGYr6OzTzg4HOljqnDTReiCs7V0FGSTf1UgyiVuYJUS29ea0VEwAtw5tEwCVadhKn1h9byqC+xsy/klKG3084jXhTyd/LR68OsfzAl812JmndDL53bZvBREfZXtRuztxXo4l1iudqHl7H2TOXlcWHI/CgNhBS4WDAk2A+pGlPabTSbCFeS0AF7zCzbSTLG4jF7UUZBGxvBqA48kG5f2hJCvspdSwBLx7i+ytuj3z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:16:12.2759
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0158efd4-7e8e-4c52-1b4f-08df5431f956
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB220062

Add the amd,versal2-gpio-1.0 compatible string for the LPD GPIO
controller. It has three hardware banks: bank 0 (26 MIO pins), bank 3
(32 EMIO pins) and bank 4 (32 EMIO pins), so 90 GPIOs in total.

Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
 Documentation/devicetree/bindings/gpio/gpio-zynq.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-zynq.yaml b/Documentation/devicetree/bindings/gpio/gpio-zynq.yaml
index fffeb5ec0645..707dd8ef9759 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-zynq.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-zynq.yaml
@@ -12,6 +12,7 @@ maintainers:
 properties:
   compatible:
     enum:
+      - amd,versal2-gpio-1.0
       - xlnx,eio-gpio-1.0
       - xlnx,pmc-gpio-1.0
       - xlnx,versal-gpio-1.0
@@ -52,6 +53,17 @@ patternProperties:
       - gpio-hog
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amd,versal2-gpio-1.0
+    then:
+      properties:
+        gpio-line-names:
+          minItems: 90
+          maxItems: 90
+
   - if:
       properties:
         compatible:

-- 
2.43.7

