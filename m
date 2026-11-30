Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031588;
	b=lqIrB+0JXy73AZF3jUTy7pKU1P9hJ4/vknJt3Q/MHuwa7//DAZPojZwtMWT5w/R+56LU
	 3vtcIcMXdIoHmNi2I79eU0W52MaUNXdTHg5rkDwRK9yONSQkXvQUe5I6DCi+3QDD5Z3C4
	 xY3Wb3EIwmr94KedAMMwfUFYmyyIZse1Jqdc1B4r82k46AlhHLG2Q9XZ40ZCtbazs7rtc
	 fBGVJa93owO+9Ah0yigEfD2XNp7+XAZ39ofOL0TbuB7gvh9Bw4Oc5PnW9MZoWk7hLGhMJ
	 jdxZvjackL1/pMNGO4/HqOePE6Mqchhc2ZtOW43PgD77mkGikrZBP6WIdl5xgrvGmSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031588;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Zr8DkpCLoP0We3fVSGEsAF2unbUDiw2aC5Yq1ntbSuI=;
	b=ooP9/Nu+bFGzmjjzgGpvYnx6sE7aYyag/fTTgToI9lK6ZN8DXf+w5tcqWjy/pPWTta3f
	 LnA4BrmWbRIWBoc1hvuZpN9r/Z03RbR+O5ZSCxJwYiyyNuZNc6PtTjz9bDUYfn1vCl44h
	 LsAhuXJYUBpLadcg/9uGzGEUrxX33b5hWM4ztyK8LNXNZl1Fz8bI80lAQfKItk6EsNtcW
	 FuCKiTljU/nNitIt7l81r/dA3a9Tp6+v1TCP7vPS6h9lIlV9hElHxSwA/fOyprR0iikSG
	 E4V5ZL2PAnYjOPi4AcwpR/GAloVAiNv1Cti6DRIfZpHAHlL7NPuB1Ezdbrc8L8ID98w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=agOWZQjs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.90
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021090.outbound.protection.outlook.com [40.107.208.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAE0606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 09:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAE0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=agOWZQjs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bVHl5G1kychzjUnkE64ZtLAxnCWftNuletb89R/xDz8+7tt/MSKdhwPMlyRMDxIcL+eHQFFnI6IhnHc/bM2uNf0gcVzUDDrRPY6ddnpl2UfBddVFlG94HMiwXgqUJuz4x8KAgP2L47bmg7nAnu6s4QGysEjvX1OXKqcJ+eGRf+rFc7hWzlTsWR3zTpdkwIyswMJbX8EbQx9IURalwpws7t627nP0BmqSfDA0vbj/wh3QpA61tJkZ8+e0Ig+RYzfTOBII7aRO8/88wwQMLXdy4mswH0vM2zYKl2JRAdgtJvI0xQlJwPLjWJ72ScLC+5sTtTm7s4Re8aCl3WeXJ0x0pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zr8DkpCLoP0We3fVSGEsAF2unbUDiw2aC5Yq1ntbSuI=;
 b=oVsWK01G8IF6ZPJriB+TOg9kvL9BPWC677D65DXLdpEyKrFej+1hsS89ubQLVaVkcPkqohps08eRQCftn1LycviXQ2OtKkl6+mnh8Oz1dFKHCnr9M79YgCv8WFCj/jb1/YRCOvYOnJO0MQejX6SXnZH1wVg1L5ctgfaMUL+w2YvhXt4UQMA0c1lRaQJyi1K0Iy9gfHqYW/uVjLrNWA3/JprtxIZEWZ0Jckqfa7TQnBfRpzdSycalyGhf8zkN3Si5tcDa4Vmh9jJo+/+y1Rr3xw13Iwwb50fuV/m1+jab4T2+s442vkqgSfaejTsBjthDBXyl2yFN6OlhkM6D7Cw+tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zr8DkpCLoP0We3fVSGEsAF2unbUDiw2aC5Yq1ntbSuI=;
 b=agOWZQjscay6hoKZswL+XhjDwXieJufq0jvPKZdYAIJKV7oVfSa7CzABuPZifB5LZOb3F+0reGeS+gPQRAQ1V4CMYIQvRH5ZuVuctR+KGv9cX0CjN8MUYN/NVqW837rGAiSHdNucUmSh9zBkXfC6waj2D2mYGA0tp2a9h9FvrJwZe8l03qaNMLC2cS1ZhKbxFdYp6+nbdnZBFI1FMtEgMXz7OX6itS5ZFElRxyOGd+uBe7Eq0dm7p/60HlaK4cRUyPZ/j/EFMWgFVC5Oy7LT6oePViwfwU4N/GsAXuyhCDQf4KAHMLCAOjrLfLtnvW91Om2fqjNjU3ygasRPI59eDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received: from DM4PR18MB4144.namprd18.prod.outlook.com (2603:10b6:5:38b::8) by
 BN9PR18MB4122.namprd18.prod.outlook.com (2603:10b6:408:133::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:39:44 +0000
Received: from DM4PR18MB4144.namprd18.prod.outlook.com
 ([fe80::cb97:ca8a:e55a:b11]) by DM4PR18MB4144.namprd18.prod.outlook.com
 ([fe80::cb97:ca8a:e55a:b11%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:39:44 +0000
Message-ID: <ae29adb6-cddb-4c5c-a6fe-2de197b0292c@axiado.com>
Date: Mon, 30 Nov 2026 10:39:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFT PATCH 04/13] gpio: axiado-sgpio: create the IRQ domain from
 the gpio-regmap callback
To: Michael Walle <mwalle@kernel.org>, William Breathitt Gray
 <wbg@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, SriNavmani A <srinavmani@axiado.com>,
 Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>,
 Karthikeyan Mitran <kmitran@axiado.com>,
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
 Lee Jones <lee@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Long Zhao <longzhao@ambarella.com>, Joseph Telaak <joseph@telaak.dev>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261126153600.299724-1-mwalle@kernel.org>
 <20261126153600.299724-5-mwalle@kernel.org>
Content-Language: en-GB
From: Petar Stepanovic <pstepanovic@axiado.com>
In-Reply-To: <20261126153600.299724-5-mwalle@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM6P191CA0060.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:7f::37) To DM4PR18MB4144.namprd18.prod.outlook.com
 (2603:10b6:5:38b::8)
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
X-MS-TrafficTypeDiagnostic: DM4PR18MB4144:EE_|BN9PR18MB4122:EE_
X-MS-Office365-Filtering-Correlation-Id: aec75875-4fe2-4143-cf46-08df4ec5ddad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|22082099003|18002099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	bC/kehZR2VATmGqw95DAdOv0WZnam+P8H0A/HI3eWp2W4U8t0qzWywUXxaDVw9QGhsSCIWYY78JKmU+vq7aI6wmMTNyec4rr19SCYT5iOJFUEhThGJCrYlB1+5n4CSWhrLER+1bSJRVOjlgrGcpk5oQdtVBU3fzb3uca6kxeMTPVeb2LqV9ig6T204s2kKkDC8pm+vHl4kXQ/ODMKH/Lp1m/gc8DHP4bDHgohK9gdD4htwExD8OZcvQFxLw3YCwBkwpab3r3h5RSjfIRPQtfTJHQrxsS1+lU+JAk+L5oOKcQHiYgDcoe11VOZ9CAJwEf8YvT4oAkZnR0/hn4iNUwjjXkBnZ7e69QJREIl1GS7xBpUNQJz4sCElOND7rkYTlE0LzcRRZDCQEJ0xLzfqIjS2x3KITvGP4+HmAr7azn798aMOwtynZPYHYpPaXg2pow56xogRRJXJ5N4j6eXci+16a2/XGTLzDa977Gz2k7c9vyDZqBQmWMQfdRpGyRq7seOttBxzXyf+6sYvql0OWih3ITcMOEVAjlPJ34PwKV3unMsarn6M3qjf6kU9yAoOnGqFQb8Rc1nNa0vo1+C1fA1Ab/xGcxIkjHnlRxyiEA3tuyL1RvNJGGe54sF244QfQG49Voq27eY6xE7wZdoSw8gEHA6LNOuXKdhBczmUyLuMqrSVjXSKph8P5T+mMbMUyi
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR18MB4144.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TERmMVovS0lETHdudS9oV3NKbGJBNkNrVWVsMW9iSGg5ZndqN0FjRklXbUdK?=
 =?utf-8?B?QWk4MGJlZkJpWGpDa1c4Y3Y2YlZyQnUxWHZmT3NMVDdnOFI1eGcrVVhKN3Zu?=
 =?utf-8?B?RU5OL1hOY3VkT3pibEZsUFFzOGk5NzVtdUFDaEJPR3FDRmp1b2RJYnhUendi?=
 =?utf-8?B?RjhyVllXbWJNZDdidE9tYm9OaXdBSmZWOXFZV3VxRnpaUnl5K3o0TmQvQnpD?=
 =?utf-8?B?dER2MTFnRlpYTU8wd3k1cG42RDhtQTRCc0JWUDJMVGZHdVdSSmNyZDhiMllT?=
 =?utf-8?B?SDJGRDRwTmdyRWVBeTlSNW1kb2Jzazd3eVc4L2NNcyszSHB4RUJ0MmJVOVFX?=
 =?utf-8?B?Zmp0NzNLU1g3blVGNCs0Mis0Y2xuNVdoRDErYzl6R2k2OHZtdDM0RXN2Q0dt?=
 =?utf-8?B?RVo4cDl0dDMwb3VxeWtYaFVJTWF6Z2diTjdDK2F1ZEJPdzJ4a0NzS2Z1VmVY?=
 =?utf-8?B?ZFNPSU5xbmZKKzJyclgxYkZLNzBUaWRzYUJEaHVaa2JjdUZOK21CdHV4ZnJz?=
 =?utf-8?B?Y3lxRnRBZ0tCelJ4NE9EREN2c0llMGRaK1R3OTZQV0FwSVhETUYrczhFU0Vq?=
 =?utf-8?B?Qi9rWGt1L1NZZWQ2bmFPYmNpU1BpM2t1YkwrWWs4N3c2RDZ4ZitSWlliZDho?=
 =?utf-8?B?RUpVZFNoNGREc0xiMzFCYkEzakswY0lHWjhxYnhYM0JTUGJJeTlKeHFzWThF?=
 =?utf-8?B?c08wT3VhZEdWclprRnJKSGhGdXoxYTAzYmU5L0JpU2FLTHJxKzZLTXN0Y1JB?=
 =?utf-8?B?MlZycWJGRFRKNTRFWVRxZUNxRW9FMDJDRXpRbU5nbjNXYW03YXN0NEJ4b1Fi?=
 =?utf-8?B?R0ZNck1xWmtCR2VYYnJ5UlpUakNHbVFPU1l6NDZQZnpBdFJlM3JSRDhjZjZ5?=
 =?utf-8?B?QUdlNXp2anNEY2VseGdZeDNZMnliM25YRGNZU3hFMzFSRjB3QWMxUEI0ZURV?=
 =?utf-8?B?YUZSS0FLMmhhSGhINzYwbmtxb3pIeFhxS0g0N3pnNTF0TFhzZ0dtZU1ZdlFB?=
 =?utf-8?B?TVZyd2JWemU4ams5ZURESENTYnpwbGN6Z3V4cFpScXE4cFZaUi9aY3IrVGtT?=
 =?utf-8?B?am04dWlZaFlRTi85ZmpxNzVCdWxpRVVqRUhqajZxSE5UN09GQnFVMytGOXQv?=
 =?utf-8?B?TDY5UktqeDNaTWQ0TDBRVjQzaUxNNFdZWkVYTDlJVzh5djRhcDkrWGlQb08w?=
 =?utf-8?B?STF5bjFHWWpsQVMrSjRXWVhLRkdvcUlqYVpWSUlRdVU2YWdZSXQ1RFQrVi93?=
 =?utf-8?B?bnNtS3dxbjhreHpDYytDNjFLVUlFa2owdjk0Q1FDZWF6azNMWW5IaFFaNEVt?=
 =?utf-8?B?Zm1pa2RtU0cvNWxVL0dWUExnR3VRTmh0YWQ0enVpUFc2WW1hYlZYNk1EM1Ex?=
 =?utf-8?B?TWx1ZEpoOXVCQmhJWG9ZaWhjVEt5WkdKL21YSk1WWG8zcW45aVhFN0duMmhW?=
 =?utf-8?B?WVBIWkwvcjFJUXNvNnpJclZZZmcwbTUwSSt0ZW0rNHlWbnZGcnFqamFyM2JB?=
 =?utf-8?B?OEo5YzcxMVNsUUROOXR0M2FNVlBWS1Zzd2dOQ3h2N3A3Z1Y0OGtGYVEyb2Ro?=
 =?utf-8?B?b3paNjZ3SDFORnRidEg4NlgrSmlhcnNJbE9IZXhZNVNuRnI5QlBFbVlJUjRJ?=
 =?utf-8?B?QnBZR0ZRVjIvaG1JMEhLS2h5TUhsQjJtb09kV3REVlphYXF1dXM0TnkrcFZT?=
 =?utf-8?B?SFlCSmt5S0RBelVhUFRLUEkzQlpKd0RIOEJPdktIaVluOUdKUjhFQnBDdWlW?=
 =?utf-8?B?cGtTVyswd1JMMWowUE9HZTFldW90R0JOVlBydDJzYmR3TjJMZXBCeWovOFVQ?=
 =?utf-8?B?SHBLd3ZHQlo1Ympma1JBMjRYaDBxYzVzZ3ptKy9zdWplMGtaSm5GTCt3SjlB?=
 =?utf-8?B?dlNhTmtCSVh1MUhYZ2NxcEJOcEhjOU9heFV4TnNrUzJzd1BzSW9jOXdIR1dU?=
 =?utf-8?B?VThNS1d2NjJ0aWZ6YVVvU2NZd0pTaDBoOEQyaHZLSTZsM2pkc0ErUmtaN3U0?=
 =?utf-8?B?WmlUc0k1dkI0eWZKQmF2QWNXTzI4QktGQ0RkczJRanpBZVlUeUZjOVpETTlF?=
 =?utf-8?B?NkxFN2JJK3Fhc2ZadmwxZWVianpOYld2VDM4V0NLSFdlVElQZ2x0NGg4Tm4w?=
 =?utf-8?B?NXNMaEpaMURWaWc0TFVDMmh4dXhYSjdNUkJkZkNUcG5wN2p2Y2dmMXYxb2JM?=
 =?utf-8?B?L0doZENMRTVzYzk0WGtqem1FOVBCTDZTQWtEQ3V2VythRG1uc3lhbWd1c1Vj?=
 =?utf-8?B?a2p2M1ZIYWxpUWMvakFCUlk3c2hkT2NxVXVYL0JiSXZTZ2RIZmRQVFkrLzZQ?=
 =?utf-8?B?RWFYdm5rV0Jaa0dwUnNmSGJ6b0RoQU9LR0cwanowbHNrSnYycUhlQT09?=
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aec75875-4fe2-4143-cf46-08df4ec5ddad
X-MS-Exchange-CrossTenant-AuthSource: DM4PR18MB4144.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:39:44.6643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UwjLHPlDvwRu5YQ0az8OiuGKBvXmrUMPHbzbNzfWKFWcRLQYtwTUTZmz2G3vVf5mOhSL4TGzIdWxtDGP9zkVZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR18MB4122


On 11/26/2026 4:35 PM, Michael Walle wrote:
> CAUTION: This email originated from outside of the organization. Do not click links or open attachments unless you recognize the sender and know the content is safe.
>
>
> Use the new .create_irq_domain() to actually create the domain. This
> way, there is no window where a NULL pointer could be dereferenced in
> the irq callbacks.
>
> Switch the irq host_data to the gpio_regmap pointer because it will
> already be needed in the irq domain callbacks. Otherwise, the
> .create_irq_domain() callback would have to set the sgpio->gpio pointer
> which looks odd.
>

Tested on the Axiado AX3005 SoC using an SGPIO hardware loopback setup.

GPIO read/write operations and rising/falling edge interrupts work as expected. No regressions observed.

Tested-by: Petar Stepanovic <pstepanovic@axiado.com>

Thanks,
Petar
