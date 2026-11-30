Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050308;
	b=VoKlcKLfMljVbsyj32F8IuFOV4S4pHZAYxy/scKE3l90e2vniFXBKLPI+rbU3Ii1KN2h
	 dhx+TOuD8d8pnb4WZPIWXUTCAvFsGuLCtxuRL0I9MVA3gufoujmLjA6DuyXJPNZAjCtMD
	 2VTGIU2D+19w+y4KEzdG+zHwifCL1MBUezjZLuZg0RblbPhM+MuFitNKBUmMz9NLoB4H6
	 v3K0ycqm8DzFvK5R47a+AM81khbrN6SWWOEmxZ16NLN//Qmbq5oqDwESAqCYY5qa8rDpR
	 3yMNCsH2Kbcs9W4QTaenCEZEI3wPWDUSX6QfZNZZZyLiLcMgOKyHk5VEHoi3PxQGjGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050308;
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
	bh=NTYZuMXOkbIAIL7DGyFntByP2eCOq7ATWsk5zhkL/3w=;
	b=NWxkg6qECYDsv9ccrEBzpx2n1YVCnvU9ASa7Ww5DWP1z5oWizuE6vH4mjtxZqwG0FBpe
	 Shg23bhUEWJDvZJZbFgTclvixWVAWa92gVt7Ul+Ji47FELG2AvTYp2uvyurO5M6RDfVXV
	 VaL6dgUwC+FEoHYDgPCykEiO3smzGhLpFs2j5CSQElFb/A3RMIcxiKSVbKg9xke8Pc1qB
	 PvLpSPLVvF7r9WYI1NRKhdHfB66YW8ClKFEsJvgAJ7E88Wk7rDWD4N0zS8dTSaePVVPAF
	 VJgz5lKvwzmxTLa+lDtN89ubHqQTkibzTz5Z+3xDI6Z3W7mtYir+K2Rzh5z9TMhfQ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Sulc9A8K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.87
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023087.outbound.protection.outlook.com [40.93.196.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5210F606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5210F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Sulc9A8K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F+UoLjUSKKzUXpbYo8ZnXRUsfk/eRpKok69NnUQBZxqgD8xbR1+sK+57rJoA0EPxUrQ6QRUqx7ZCZ9GH3gR7d6xQnRI1jFoZVrGrbtRLg96SyhqcXcQnXwz2fcFdV8DpBg04qauRU4mbmApX7c9OoJqItP2HHEBdbZqFfz3ptimGIJqEm+dBoNFmsopuFFyO6oKpwKVWq4yY5zyvnnSPul/COuOe2zg2CM+vLT4RgLvbsdOBXRylky36+9HsJBZFiz5kNFc5NYbn3xGGHylTfn+IXrWW9O7eF2vepuncIeVNZH+xeSCg91ZNs8sxvorryd3fnlxlEpmCyQgaiju70g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NTYZuMXOkbIAIL7DGyFntByP2eCOq7ATWsk5zhkL/3w=;
 b=v9yFBTVBqgsWaLJecIup6Kq6lzLE8haonEVIYM5ixW3jdSrkR4kdH4m9joZcgeX1Yjo6f5OWi+THXM+SNTvQ5REOoJwSMQuHYI53W723Vhif5xBbZpuK3SzK1g4gPDGygBMAU4R7ldVqAfNaRrPTx9tSxzl3Yh9iQuO6C3tJkTElTOobZCXye/Gc0dcbLKHj5wIi1PzG+sz5XVat1Po6dyLSzPpzorYgQWayCOkyPyY0d8Pf4+rgh7AYM3lxX6E5kH/Q3AcKnrNoXVOkqM/cflgn374OiKdR4NUWEdeEpwHueSVWXthZNipm0OU+gllYA9Nlg4cELlsLBGX2eyA67A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NTYZuMXOkbIAIL7DGyFntByP2eCOq7ATWsk5zhkL/3w=;
 b=Sulc9A8KeK23Yn89PC8m+qriM8Y7iHUq7hlueMl/yos0cjZsZCDBhy85ngt3FfkdI9XDqPNt0rmJ+8w1FuRFDZzU23teIvbpiPaEE62ZDJ7pjwxkMNQdFOSAGUuzV7nS3PM+x94A7Q6S28pNIKeq0fnSNn4pSyN+xgFEdreDXkKGxg4TDAGxQjh174XGZP9Z1cNIEj26F7RqqX6cusJFSMhNw8BjCvmE1FNmoV0Sdvg6e74PJeuATpzXpBjEDXCjy9HYyQs1BQiciV6NYazwCp5mlwfUjqk+Ucy4/scG6OEKXf0lDTiXjjM8QmK8shymA9MylcgN4Xjb3fG4alfkcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received: from DM4PR18MB4144.namprd18.prod.outlook.com (2603:10b6:5:38b::8) by
 BN9PR18MB4345.namprd18.prod.outlook.com (2603:10b6:408:11e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 14:51:44 +0000
Received: from DM4PR18MB4144.namprd18.prod.outlook.com
 ([fe80::cb97:ca8a:e55a:b11]) by DM4PR18MB4144.namprd18.prod.outlook.com
 ([fe80::cb97:ca8a:e55a:b11%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:51:44 +0000
Message-ID: <af4be756-9a76-4124-9417-abf2f46f0ac9@axiado.com>
Date: Mon, 30 Nov 2026 15:51:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFT PATCH v2 05/14] gpio: axiado-sgpio: create the IRQ domain
 from the gpio-regmap callback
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
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-6-mwalle@kernel.org>
Content-Language: en-GB
From: Petar Stepanovic <pstepanovic@axiado.com>
In-Reply-To: <20261127145232.814492-6-mwalle@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4PR10CA0011.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::14) To DM4PR18MB4144.namprd18.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR18MB4144:EE_|BN9PR18MB4345:EE_
X-MS-Office365-Filtering-Correlation-Id: f192e76e-e4d3-43a6-dc68-08df4ef1736d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	ygeldM/jFCcOYjdK4i3QEJO5f4Q0j+MKMnwrLJnlLlGtNcsR75UCfFUSUNznhaB9RV+zgolW1Di7lG0gUPaL/6F0v0zmm3HG/pxOJbDD2ZdivCAv7BDkef7CKXA+2LxsynYIF2Ng9vXoOPFbrsraPum+swLIf/vrejAnHXuuG1AeUPJJ/Xj3g7bUP7KvsB5YTTnxJBgEpZD7nqZ/CVkWT15Gfm3rOduMCvOo8w9yUBGrkSERBqdBpZ5otR7T1qTkxagiAG04h7FB67y5XXDhPmsS1C4tNE0RYZN71xRaQyi/eaav/wXBLSxTwpbL6cRzhRG1IHQzV5h7qp881uvw1/cKiCVk1lEZ/HrHv2ujKvpoONb8OXbRnaJFczhI5dXKBq1dNLLaAWi0V5FzDnUfrlzeAPL36jMxtBBEH9ByrLltOMO5NtEx7jfCHEfZhnPuUxg339QIIjJT22NbZYf+kYaD+ycKXN/qBDqdau5W1i21dz7TSyk/jeLo84a+Jbm9+ld0Un+Ucqyai2BVox3oUiH4AefL0SQ21n3dPCsNKxAs8N68fvMQlfeM6aAuZHHLOAMjkGOFm/x0q74SEnJ4ekCJYnigh+7LUM3elJeyCAPbsQKh8s2PY5GfaNMYY5CmBaoo457dIMSbvx7HEvdtKe8r0zweDbG5mo5nk2EOPOq4JQfc1m/hO/jJ5+zaqzz7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR18MB4144.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmhNSlpKWDA1VVVOODlBVnFRTHJQeXVzbmQ1MEMzQWx1eXBXcGJmeFB6RnM5?=
 =?utf-8?B?dkM3K1g4aHRRcUNSbzFSK1hnY0Y0bnAzd3BxWE5kSnY5Wk1JRkhFdlRyOFZq?=
 =?utf-8?B?R2R2OWpoa0lNbnpmamlRQmxVRnBJV1ZRVlFRaUsxaGtTaEYzc0gybk45V2Js?=
 =?utf-8?B?SVBJSytrbVpVTUNpTUs3b3JjNGZPYW9vY3hQZUNPQW82a2lvSUlrTVcyaEtw?=
 =?utf-8?B?eDdPeUN5VEJRemYrTGRyOUZLR2haMmgySDlRR0VxMkZ2OGtKZVBZVnRNMWdQ?=
 =?utf-8?B?MWRVVlJ6Q2dobEp3T0J5OXpkWmZUcDZORnFsOE1hR1hNdHRoZDIvbGpxNXBD?=
 =?utf-8?B?Vk9Ddyt5QWZyTlV4VGw2MHUwZkM5R1NTZ3FsNFR5dktGTEx6T1I4eWxjd0V4?=
 =?utf-8?B?SGIvNDhNYk9BWk9WcmxXWmFhS2Y2RXRzcGM4ckRvQXJ6RkphMkFVcUlFUDFT?=
 =?utf-8?B?a0g4TDc1cXcyeTZiRU5uRjZiWHArWEg3cjdBLzk2Q1daQzdDZDZGZkNPZXhF?=
 =?utf-8?B?NWtTcEoxNXJoRnphamZEeVFNb1Y4SXJNemlmQWVYYzB2TlI2dlJiYXJFdGFX?=
 =?utf-8?B?VkRNaVJhTFFydk5ITFZwQjA4NmpIWEtsWk5lZHdrR000bURTc2IzRldVNTlE?=
 =?utf-8?B?ZEdRQ1lac3RJam1tRHpKVzFrQU9EeXlYeXJXRjlvdEt0R0xZenBoSWN1WTl3?=
 =?utf-8?B?djZPU0RwMGNEQnh4OS93b0srdXNZVW5EcXBUdzRjUzV1OTExMXVCSXlUaDVI?=
 =?utf-8?B?NXk4NDM2UitLaXIvMmxLbnJoMjdtVEtYWjg1dWRYdGczdXE4Yjd2QjNIVTlm?=
 =?utf-8?B?aDNMeU1xQStPL09lejc1RDlOMTZKaG9CMHBRbWtuTlliVzdNQlltNHVYMkZB?=
 =?utf-8?B?VmZWL3ZNVlNSWFBaMTVDNUtiSzNqVE5qZkFVNVVpYU5neE9saExHRldzc0VN?=
 =?utf-8?B?bDZzU0QwaVRPd1V5cVhoLzJqV3FWZWQvc0VSUlhwR0FzY1o5UHB1enh6SzFH?=
 =?utf-8?B?NFZoOGg4emljTVN5aForNUhsakxLYU90T3FWUklXOTJKVHkzbDZDOTd6WGpK?=
 =?utf-8?B?b0tqYTJDaHVWY3drVWpMN2N2REcxWWo0aTVuZk9lbWRCdEZTajNaampoVHF2?=
 =?utf-8?B?Myt5aHlsZXZ0ZldwS0lGdmQxM0dNQUp6ckdjeXNRdHZGWFh5TERUYmluU3Rp?=
 =?utf-8?B?ajZkWTg4dDlzbEc1L1NsSTlKZkhQVVMyK29iamtKR3pMVDlVQ1A3bXF6TWpY?=
 =?utf-8?B?Q3o3MWRJdExSSlZjY3pkdk9YYTdjN3BqL2pxUUh0TUU0WGVMcVdJV3R4akpE?=
 =?utf-8?B?amJGYy9uMi85YzR6RGgva29aTWpvSXFoQ3I5a0M4eC9sS3RvNzlkQWhuTzRi?=
 =?utf-8?B?NG1WME1rUVZRcUF3TGRvZXNvbVp3QUF6aTFTb1VxcnlVUk4vWGYwUXRYTFk0?=
 =?utf-8?B?LzhYa1krUmlQNkozd3JjQUhTSjBrM0xIS3k3NjF1VGd1THFFVDJaU1R6ZUJt?=
 =?utf-8?B?WVc3OVdVcXdUSkdyUnI1K2VMN3RLVEsxM1dnQjZNTElITU5mUW5WSG5WYzYr?=
 =?utf-8?B?SHpqeVdrSzJPcVRxUnlua2FVODBib1lTS3QxL0xzRFZBb1B0UVlHdDF3ckFN?=
 =?utf-8?B?UlRJNEpVMEl2Z2ZwVHl3TkRaUjk5dHNabVVkbHFOU2JRQmJTSWtVSEU4Qmdv?=
 =?utf-8?B?K3ZoUVlhUmNvNHBPNitjOGtWbHBtSXdRZWJLejUrc2NyTUVRNGR1aHdMSTlT?=
 =?utf-8?B?YndHOWdHS2ZRdmlwaTE0djZnc3BJOXRQUURQVURBRmVwWE1ITmRsYVRMZWpZ?=
 =?utf-8?B?V20yb3B4TDRpSXAra2ptTytQemF6UmpJbDZUTjAwMWNKL2JoVHZPUklSYVJv?=
 =?utf-8?B?UTBnOEU0RkxpWElHcDFYN0tOclBTdkxJbWRLeVNpQmR0OEk4czgwdmxqUmh2?=
 =?utf-8?B?ZS9mSDJ2Nmo3VmlvN3BZQ21tZkdaMURtcUZZOW13aWNSVjJSaW1FWm9YdDNz?=
 =?utf-8?B?UW1taFJjdmU1R1VRVmVSVGZoM0srQU5xNGRsRlFISkIxTCtvaEtlNEd3aFln?=
 =?utf-8?B?bHRNdFhxdVV1elBTeVpueW96Tndmd3lkeWVxQ1pmaXljZFlydUVYSUUzWjRn?=
 =?utf-8?B?QTFDaWRHR3NLZnRWbXNvL0dCRXZoVXJwY1BITlcxbHVTdTlldWxwRkl4R2sy?=
 =?utf-8?B?Yk9oOElDbjZ2WXp3VWM3RlBsTHpIZ05GMGh2VjRoVlUyQTVKWGU2Q2RrRldK?=
 =?utf-8?B?L0xudTRrZC83MEJiNWJmaW5ZQjRtYVRDM1NtMm9sYmExSTRyMTdPdkhmODBt?=
 =?utf-8?B?eWFHZFB1UmFOczlPbkJVZHNMVzRKazJqQ0tmc3N3eEUwTm91ZCtOdz09?=
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f192e76e-e4d3-43a6-dc68-08df4ef1736d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR18MB4144.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:51:44.3568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6WhcxAaIiZJdb+7uZsIAFe9DzvFWHoqUloXahsaksdrv3ls5lIVFWPQ6NcyMECF6sXsRKDfjGWgH58mhZJ/x+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR18MB4345


On 11/27/2026 3:52 PM, Michael Walle wrote:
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
> Don't use device managed resources anymore. Instead use the new
> .remove_irq_domain() callback. The driver didn't dispose any of the IRQ
> mappings before, although irq_domain_remove() mandates that. Thus add
> that to this callback, too.

Tested v2 on the Axiado AX3005 SoC using an SGPIO hardware loopback setup. GPIO read/write operations and rising/falling edge interrupts work as expected. No regressions observed.

Tested-by: Petar Stepanovic pstepanovic@axiado.com <mailto:pstepanovic@axiado.com>

