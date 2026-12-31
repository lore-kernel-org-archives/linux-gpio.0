Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798711198;
	b=fDXpgPft2YqT+F+Ik1p8KPpd5O8LjXaZbKRtWYRchItX6oIXEDt6GxB5MiP7ug4pyyl3
	 Tm9e+LuNCvTSpHdfaW202x1+aFZ1L0oLMXZ8mte6WTmR758tActEN5y6HueGzAzoIWNbi
	 zGPIoLM4bRaDMeblg2uUGq79wmcK7NZ82ym/GiFWJICOevlNfVYk1RmoK4wsm2fxSZKkX
	 j1J5U1VVwmYUHwRsAKBFFDlFyR5UbYogl1d6Sb6HNe/Z2pZYMyoiav4vbQzd2yLpfgBp1
	 ZCQrXXlwolo/gI25C1nGnEwhGaVphRJ1OSJZqc94I/+6ykB26V2v7nAzt4STrutS+xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711198;
	h=DMARC-Filter:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IdsxFvd0CxPM+dbPXpDUvYouh/4PYbPhh66gc9/I8h0=;
	b=eEVINYXZnhDW1JYT3pMonr4VKKFpiEouVYOLm1XTh3/aNe8FW3XFhTy1am5v4V0pDOXc
	 DBcAN/kbPzYYL4qJdYtnGaDlXqPZ6q4PcU2D2deRJjQ2nxntfMkTbg8amdYrJ1kDzELnq
	 y0RQh9O5quT+QL2wvUdHK8/X9n8rMeTu7lcGZSk8vcWunb0r3s/Xj6h+ja/f254V8IQwK
	 WCobREOlw6YTtLwKCEwObuYBRcpthV6KGfmhK7TpVsXWLQh6CZHbYIgBpCmnjfpsuiLpk
	 xES0lJN0dx8KzlZN/Gfr1rkvNpMbCvFqfiPk9MsCY+IOYpYDTRHZIoEmsuENe17XTpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=lecomputing.com;
	spf=pass smtp.mailfrom=lecomputing.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.128
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2128.outbound.protection.partner.outlook.cn [139.219.146.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AB0606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 09:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lecomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lecomputing.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EREykSz+k+3LxJ1eP6UiQp36Mh2OAN7Zk1qDtCe7RZI/jgUQqgPoJ+8eUdL56rXNRaZVOfBGrPuI50gGVfsLKFSMx0d2Rjhkr0fFRhjnyujicXJ5vdNHnKtKV2CjQ3SgEWuWFB7FZslosCvEueF7jfJg2bSCKFboUbJR0NzyVV8yJGvT8vamJxm7cD9/aT26oZTZubGC6jeGJ7RSQo6NDMb/8vWNJwOppNRtjeUpP0OCh7eAXP5Kw3UiyOarw8HfI4vjZTs69ENE7zuZheP5LB3qrryUV1etd5KCgXnpz5y53v6T14Ou84VsR3IWGd3q0P5tlc1/LVvpsSUKQkMY/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IdsxFvd0CxPM+dbPXpDUvYouh/4PYbPhh66gc9/I8h0=;
 b=jkV9Qwc2aN9pfNeEMMdmDtwjcKsIrPeQQn3EZJF16a+XZPcHaeZrCZmR3B8TxO9uWT/HVRY3DQHGHjJG9pPhZ1n3wUol9aJdZTbEi1IuzkTpY31iS3OX/xMSKyCyHeHXZEqgp7mJjV7hQJ78ZXQ3gBpTk4fDr3ob4ZstZoFBAubFGGr3mHzK0jwqn0xFD8Zg75ow6qArcjDuAVGNl27xVX0SCMPtYed9WWxPepZLbR5rjFDVWWq7ovDat0vLcaXd6E48Vhr2r8BnuydR4U8DQzK6bXKIAl0y728cJa1UenKPBZ+9keeT/gKRNE5kz93EGlEx43ZB6zAFDaTkzjibtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lecomputing.com; dmarc=pass action=none
 header.from=lecomputing.com; dkim=pass header.d=lecomputing.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lecomputing.com;
Received: from ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1c::9) by ZQ0PR01MB1269.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:18::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Thu, 31 Dec
 2026 09:59:45 +0000
Received: from ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 ([fe80::a8fc:7819:c4:ff9]) by ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 ([fe80::a8fc:7819:c4:ff9%5]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 09:59:44 +0000
From: Tim Tang <tim_tang@lecomputing.com>
Date: Thu, 31 Dec 2026 17:59:44 +0800
Subject: [PATCH v3] gpio: dwapb: Support several parental IRQs on ACPI
 platforms
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-gpio-v3-1-5bbd9e2fea95@lecomputing.com>
X-B4-Tracking: v=1; b=H4sIAI8nNmsC/22OQQ6CMBBFr2K6toYOLa2uvIdx0XYGrFEgFIiGc
 HdbjSvd/Z/892YWFmkIFNlhszBnI6XACg/Oa9K6NlZWAhRWaEttC2lSq0kjSkcg2XbDBppDDF2
 buDJVf7FtQzxg9kABaS8Ub/rQcdpL50BKp4TJZD9QHR7v06fzp8fJXcmPmc2LS4hjNzzfv80i7
 75K81HOggsua4VaKKBK2eONfHfvpzG0zS4llsUz/EMhodojGIfoxV7/ouu6vgDC1TIuHwEAAA=
 =
X-Change-ID: 20261215-gpio-e94bb244b518
To: Hoan Tran <hoan@os.amperecomputing.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Lumin_Liu@lecomputing.com, braden_zhang@lecomputing.com, 
 linux-gpio@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
 Tim Tang <tim_tang@lecomputing.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711184; l=2800;
 i=tim_tang@lecomputing.com; s=20261231; h=from:subject:message-id;
 bh=pkfL+LSTZqN4DoeNuRNn/Z4byKuerQeaD+fRpHajuZ8=;
 b=Pz6kf8cXohYmL1nkpJJAn9AGjqGn2QPRMqVAOlt0K4vGxRqlpa8BbnL9rDUg+v+1RJnQL0yHI
 bJ5gl2cm1TfAjI9hEk6dPBr6Ti7apgBv68+HniGVf5urpA1cmIhnweg
X-Developer-Key: i=tim_tang@lecomputing.com; a=ed25519;
 pk=RRe7BFP2kwD90CnVV0d1Qp+sD9BPTOxSJMtHBePj9mQ=
X-ClientProxiedBy: ZQ0PR01CA0024.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::19) To ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1c::9)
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
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1175:EE_|ZQ0PR01MB1269:EE_
X-MS-Office365-Filtering-Correlation-Id: d4492c6d-acf6-4a72-38d9-08df6724cbd2
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|52116014|376014|18002099003|38350700014|10067099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	R2Kjy4idewKAcgqSolJALRJkcwYPaw/kE4zBbRrS6lF6TX00Gy9vp/PrkkBltZ5M/JV80p+MTqFGrfRp5VPxXvNy2y1HUe6nGEREaM8yW3qgN5pYIa2n5e8XrWu55E3yEtW31gXZiSX8QEOe1SbwnH1S7GWLA9Wh5ToKtCXPgaCJ6IqgzBVxcQsliqRV2uFHbviF+CDUo1a2g19HRm4MjtvF42wMszkHQQqzWafYQT3LXiMxFUOb75itKbmRHo7rr8SqtNS3gkHAirOU5j9meQnPEpJEd6MK5motAo5PiHBpSidVJODg/4LoHohO7K08g3dr6jv0uCX7Xm5AAtFuWT1S1PM6J8sfDMQ6TnEGHpfTa6i3bHMeSyT7HLhEXqbKwrAFBQxviJFKucZ9lSvv+2tWtOSKkDsbEKAiiglqDf8S98hwGSxn2FOrs0D6B2eoIcI1WpoaowpjkfNP7iMqlV6ChlOJYZd1Otg4lgdlP/3DADuhMa1rBJt+BlPNNnpbiuXnpUb320XRsiSAIdIcJeNZrf2jDvTmbHiJDUkyohmPAYu4KTtiHCdrvRkfqU3D
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MnR5NWkra0wrOWd5K2JZanJueW9GSXpRTWdSTitvT1ZlWDMreTd2RkVSSHlI?=
 =?utf-8?B?eTNEVzdzUXZhd1drS0I1dlVoVEpFTjBLSEFBQy9pMlVudHc2MkIvbTk2MExO?=
 =?utf-8?B?cTY3NlQ5VzFmQklFOUpQMEY1SWtLcTBMSVhmM1VqajVxQ0xuRktxcGYweWJJ?=
 =?utf-8?B?TUo5b21WQ0FoU3ZKQTVDaHV4YzhiZjQvTDAxaWVaR2U3SUxRbFBjMjdsQ0g0?=
 =?utf-8?B?M1k5eTA5R3Qwc0dDUGJFTi9wVDdjK3BlVk4vL0hPMEo0RmtoenJCN1dxd3N2?=
 =?utf-8?B?d3AwWGlWd3RRYUlBUmNYYlpkTlV2d1JEMzNMbWw5QVdWQ2I4NWR3eFhRZFFU?=
 =?utf-8?B?b3RrZ0tTTjRIYnBFc015NFN5eitIbXFXMDJFRkZYQVQyNDkvTTlaYVY0Rms5?=
 =?utf-8?B?NXkxVEtmZU1mUjRWYlA3bU9YQXBPY2luakV6TElHbWY3dmp0RkxNb3NiTU4x?=
 =?utf-8?B?WmVXbTVDUGI0djhxaGlJZllqYzFVekoxcXd6YUF4bTFoY1pST2xybDZpVHRD?=
 =?utf-8?B?NmRHdDVTaDdhb2M0Tkw5Tit0S2dMeVdWKzJGN3U2SHN3NHVLUmlOUFhLSlpU?=
 =?utf-8?B?b3BXZERVTE9ocUhJa1NrTVFlTGF6QkhQQkhZOVYrMXlTKzlxZGgrSHFNYmJp?=
 =?utf-8?B?U1FMYk5HaEM1TFNSeXhqWVRxWEsxa2o2WlowdzB6RW5NTVlLT3ZOS0NKQXlI?=
 =?utf-8?B?c0tnMEJZZXg3TVdiUFVUVG9WNndpSUVKVWFSYXZYYWRlcU9FbWdtQWs5eVdE?=
 =?utf-8?B?VWI2YmM3ckRIb1dkNktDUC9ydDBlZFpuN3ZLR2NsVXU1VHVOSUZjTEVwcEY2?=
 =?utf-8?B?Q3dCbWwvZXhyTm8rb2hML2FKN2ViVWc4SU1vS284RDV0NXBaQU9qWFhUN21h?=
 =?utf-8?B?d1dQZnFQdWhWZllMOFZybjA5d0dCMUN0OEsxUXhMWHpHLzZqWUVGbzhaWUk0?=
 =?utf-8?B?SnJqYk1kWHREQVF4WnZQdm9UeXBOUi80SWtzT1Q1Q3VmOGxIZzN6bG81ckxZ?=
 =?utf-8?B?K1ZzTUUxUmdmK3dnV3UrdzRkV29KSElMVEV2Mk45OE9oN1I0S1p6a1hBNVBl?=
 =?utf-8?B?RHE1LzBIcThhUmJza3NFd1FDTFZwNy9zL1VyQjVFY21sWVhNTkJmMVNuOFpo?=
 =?utf-8?B?Z085a3Bpd21DNlZ2TG5SSG5rKzIwK29KcllsRVBaNlNVZ2NmbUw2S2R5cUZy?=
 =?utf-8?B?RWJzdGdYOHQ2TjhLc3N2dElueWxIcVQwemJVeW9uWnVOREFick1sUXBGZXRv?=
 =?utf-8?B?TFdFOCtMVEl4MDlYcjV6dmpLWGlWbU5kSXkwU3daRGFaMFZHQ2JyUlljcU1W?=
 =?utf-8?B?NXhPOFhKWE1MbDE4SXFtUEdROC9DdHdDVEpNdEc4UWlEaER5WnhjTkJMSDlV?=
 =?utf-8?B?QmJSVGh3b3MzL24wbWZQZkcweWZHcFpaUVg1S1Urd213T1Mwc3dodzdCd0RB?=
 =?utf-8?B?T0d2RERRYjhURENtR2I5eVVwNGVsRWNhdXo5eDUxUEI4d3R6bWhFWlJ6R1ZR?=
 =?utf-8?B?WFU4ZzR4Vkoyb0NBQTVmWjNzU054clpMWmhCT2dEc0ZzQmNacWVYT1Y4d21x?=
 =?utf-8?B?elZBTERsREtiTmlQSHd0Z2FiaTUrYUNQcWRqZEdqTC84UHljYkowc3RTeml2?=
 =?utf-8?B?MG9zTy9MSEJJMlgrU0pjY2VTaUdpZnp1ZkJ6NTI0T3ZQRE1weFZZNkU4UENm?=
 =?utf-8?B?MG5yRTNybFg5NEhMNi9PeEJwVGs1ZktOb1JTV0FlQnZmbHMyUURCR3k4ZnZq?=
 =?utf-8?B?VVZDbktMV0xxY2VXZTNJY0tqRW9rZDFUK0NFeVhGNk5mU3JsTnVjbThXMUdy?=
 =?utf-8?B?aXRkb0dSanZLZEJZNDR0UjlybURHM293dCt3ZTBzK0hPRENXR0FoU0Y1SElY?=
 =?utf-8?B?Y3NvaG8wT0dFR3lLdWNyOWR2dU9IUUxEUGFDM2pvTnp2UFFwcGkvVmRVSzJU?=
 =?utf-8?B?ejAzVGt3QU9zUUVKNGFETjFFdEhwblRIKy84eUJWODdlYUtWZGwyZWEwbGph?=
 =?utf-8?B?ZmhUMlh6c3NVN1ozbi8zOEZPbkJ1ajdLdkNJblhqYUNxZVNOMFovZ1FteXBH?=
 =?utf-8?B?VTkrNjczZmFoSkU3UFlGeHJIKy9uVml0c3pjWVFzVVBjWXpIVEM2WEpRRTlW?=
 =?utf-8?B?NzgyVnczeE5TZjlCUXJYMzNXMzVnMzNYT0pyVVlzMjBEVGNUZmpBMERZOE5C?=
 =?utf-8?B?Tm9xbjR3alNJVDhHK0s5Wm1EbGpVUkEzTzVqM2I5Z2ZrT2Q1OVlZWGp2UVVj?=
 =?utf-8?B?KzVCWElPVHJsc3JvQUlTQWMwWTBEbDVQRlBxcEJaYzI1MzdubXVaeUhiMXdj?=
 =?utf-8?B?MzdkN3p3V2ViNC9ZVHJPNHI0alFZRjc0V21HWXEvelF2Y0hFQ3owdz09?=
X-OriginatorOrg: lecomputing.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4492c6d-acf6-4a72-38d9-08df6724cbd2
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:59:44.7371
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3591a018-3909-4ea2-aee8-843d5abaed8d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JTsiNehhK3xrwe+7j0GgrFsQGzeAlDoFcP7xykDn6ljo5LvQI7uDAh7OR7bSDyvT2fC3U3v8leKY/4wHZhHiOiKKjRRxmr/4MXOrsA5i3tQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1269

The DesignWare APB GPIO IP supports either a combined interrupt
output or dedicated outputs for each Port A GPIO (GPIO_INTR_IO).
The latter is already supported with non-ACPI firmware, where all
interrupts are used as parental IRQs.

With ACPI, the driver assumes a single IRQ shared with other
devices (as on typical Intel platforms) and requests only the
first _CRS IRQ with IRQF_SHARED. Additional IRQs collected by
dwapb_get_irq() are not requested, leaving GPIOs using those
lines unable to deliver interrupt events despite successful
gpiod_to_irq() calls.

The new LECARC Bluedot arm64 SoC uses ACPI (LECA0001) to
enumerate DesignWare APB GPIO controllers, each with eight
dedicated GIC IRQs described in _CRS. Previously, only the
first IRQ was requested, leaving the others unusable as
interrupt sources. There was no working configuration to
regress.

Use shared handling only when a single ACPI parental IRQ is
provided. When multiple IRQs are present, use them as dedicated
parental IRQs, as in the non-ACPI path. Single-IRQ platforms
remain unaffected.

Signed-off-by: Tim Tang <tim_tang@lecomputing.com>
---
Changes in v3:
- Reword the subject and drop the Fixes tag, as the platform had
  no working configuration before this change.
- Add platform details to the commit message and code comment.
- No code changes.
- Link to v2:
  https://patch.msgid.link/20261218-gpio-v2-1-7cd28bddc197@lecomputing.com

Changes in v2:
- Fix unclosed block comment in dwapb_configure_irqs() (v1 build breakage)
- Add Fixes: tag for commit c1b291e96a6d
- Link to v1:
  https://patch.msgid.link/20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com
---
 drivers/gpio/gpio-dwapb.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c
index 802088448953..009ec4e5fbf6 100644
--- a/drivers/gpio/gpio-dwapb.c
+++ b/drivers/gpio/gpio-dwapb.c
@@ -496,8 +496,13 @@ static void dwapb_configure_irqs(struct dwapb_gpio *gpio,
 	 * IRQ lane shared between several devices. In that case the parental
 	 * IRQ has to be handled in the shared way so to be properly delivered
 	 * to all the connected devices.
+	 *
+	 * The IP can also be configured with one interrupt per GPIO. Such
+	 * lanes are dedicated to the controller, so when more than one
+	 * parental IRQ is provided, handle them the same way as in the
+	 * non-ACPI case.
 	 */
-	if (has_acpi_companion(gpio->dev)) {
+	if (has_acpi_companion(gpio->dev) && pirq->nr_irqs <= 1) {
 		girq->num_parents = 0;
 		girq->parents = NULL;
 		girq->parent_handler = NULL;

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261215-gpio-e94bb244b518

Best regards,
--  
Tim Tang <tim_tang@lecomputing.com>

