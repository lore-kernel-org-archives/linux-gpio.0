Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633648;
	b=xWX1yjXIl6p7VTBMazeFeeFpWpn64TF+zLhTIzzXpgbGKrZdEZnowuI0/parlve5ncCf
	 /2KIiEk2NuIz4mHjRHMEju6uMeV9pWFpHg1U94n5EinTjFdad7/pNHN1eZ14ekiz8Pi0I
	 fYYGFfeJiP22k3Qqn5JFeeO1/a0ig6PXh+BUxPkUxxyrCi+xqEhSQ76H9948/5ne5LZz0
	 XvjXwVuOfc6+vEvmhXewaQ06gwaHM99ZzcT3vVUBmqQif8Rgfg6V+qMNbnuzdx6FaGflv
	 mLKyLHvhXG2pXjAKmlFLDhf6f14e2ZTPxHhg7G5HyPSFZhfA8uIsNLeHpxGkciFAa+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633648;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=78du0vO4/Nh8jEwLOkGvU3UqTFQ37DDT3i3gQ3g7qdA=;
	b=MeTII+j81Aol62AKyz/sfoii6VZuqN/fdT+/UyC4sC3xT8FGdbZ+qjRhamRCB+iePhJO
	 0S1i+yGhr9zVj4IuymXHwP5TW90XaYjNaxQV+WY/LuZupTM6C6obhioHS5A1SOm/vClpe
	 q6M/oYKm3tGsFnHKMrKPb+fKvg382HRTE4tMO13IMMdGr0sU3iCB6j5FwH7CK4NwUA5sj
	 HmRyEx73mh3Sh87nKxQfNo+27T8dW198W+A31Xm910X3EmMXRuuzkx8p8AOGHq3BdrE/b
	 yFDB/GeL9SxVRfZg4/Qgwq7N+4R+0TqOsTrNxXJsiNoDw9wt3v3k76/vxvNqBOq+JuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0BFFNXKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A3F606A31D;
	Mon,  7 Dec 2026 08:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0BFFNXKm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pv7HU75JH0itas7dIa60QUf2Wnd+f4199WwqPJk9gtDakNEJH5CbQOdYDnSIE2YWyRZqXBVfaHkanmdioyXJEzDcDFrhB+QIlAGK7rIQS8xGj5fEy+1cn9J7WhCnDbBmm5IKXVn5iyV2w28iSdMXzrTsnAqPSdkrGALJmGkupqzjGyOJo1GD/AT0xpeHpOG2JbKiHcj/2Y7DwQXPuWZUpLZ1AB/K7Gq7xcU/uBhrE6wTpSYjABYqG2mTYgpMaSqFYZlib6be9LzZqEOX5zjjS7IpT6v3K6HdnXvR2veOIr2CBUDtGKo477WqXc0aLMrWH8hso7Cvl7E3+tfDrhyq/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=78du0vO4/Nh8jEwLOkGvU3UqTFQ37DDT3i3gQ3g7qdA=;
 b=d7tqcLQV7/P6RyRkf0rl8QH1KjjUtJr3rqVHgOd43dzz0vuAgjSafHxYacpKWVwUhZER9L+CmG61AfRXGAxu0X1RkkPRNF1XzASSbW5V0GaC4KoCu4ko3MURQSeQvTzKkMqjV4HgQzBE+odG+FroRHO2Y0sbICTGZSreaHdYgYlv5VLOpUkkE4GSmcagXIEE8K0H9GXPLcTGfw6EwjEVFwdRmk/R4suwE+EFnV5HwQT4fjOsdSd/hfNPa20/sTz1Lx+/WhoHRN5DHJXLmEYsmR81LxJYJ55/S3rv+yZftZKhikIl2mMQevBT7Z8AsBIz2M1Q1IJfC7S3GxXqYbpZzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=78du0vO4/Nh8jEwLOkGvU3UqTFQ37DDT3i3gQ3g7qdA=;
 b=0BFFNXKmv47VvRzrX3axAy4ne8zl5gqYYWizZ57ZknVjceeaZBByPg3v9oZb4Pypub7LkUXA8dO/QczJZHqLLjv+UGVIihfS0u+6kOjPFakem38fYCQF0EOWLFqBNUjprxmUuIkex4tVzDfhyCYDb5q/HnIpf2073uWdzj4lQxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by CY5PR12MB6646.namprd12.prod.outlook.com (2603:10b6:930:41::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:54:02 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:54:02 +0000
Message-ID: <082a685c-693a-403d-90e2-c2b905a2c1bf@amd.com>
Date: Mon, 7 Dec 2026 09:53:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] gpio: zynq: Add Versal Gen 2 GPIO support
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>,
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 Srinivas Neeli <srinivas.neeli@amd.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0002.namprd05.prod.outlook.com
 (2603:10b6:a03:254::7) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|CY5PR12MB6646:EE_
X-MS-Office365-Filtering-Correlation-Id: a2442166-18cb-430e-247b-08df543fa429
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JrGKySYxb8pQm7RzAAiyZseRkGurZ4Xr8qYJ217Ow7F9yyxPmmt0Cg26cyq21IfJA8MyuMa2f0gf8vqPFrU1lAkhDJwSEG5tmnOKkbQM4ZkfcJEBuOLBorvlHnAoDQ95auRSaqQXr6tfiO0ZlNClqilrB3YlaNIseFRboGdTkU/vVhcw9tRmrIOp2ZUFdbxdzC1twkwzZ632dSDEw9FBuCRb61LAahxG/7ibK4PNR4HbSps4akrJfNnog3msQZnHn+E3k0bItRKiIhvpOUT1s4Hhec16TCpKdLtMC2z4uD4ZelMIEW3SkClKCtYKMC5ZwZp2ZmGNTjPSjfvlnovUJkorzqmQtI8/ae7xeixY7GXZn+LRvjI/dfC938Px0ZgwSCG+mrwmRaj+BZTSyqksiITxPxcdM4RrxydWGKGUUUBTa2yQY8uNNxJbdULscyCGx98TxKYFt7dLxIGa8thEpYUgaBVie9CBqbGdgwB6rFTQgNHisG0J1gjX7TYHE6xDyjDCVSzdYYo7/ochezSq/PXJjJViLMkImUorgwEWGf4XCLykFKu7zsmBbG25cwgW8REmYizKwlatKaghyFakRRC5nXB61xcUjOYwue7FwDicPmlvsYZMKGmNfHP0VUumoIgb0kUByNjkBHliwjJ0PQe+pK3N4kbgr2ViKSvG4pE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFRROU8vYm9CMU9vSkRzcldzblFrWEFhcVlvY21ZZndsTWY5eitIOVBBYWlE?=
 =?utf-8?B?K1JiWk9WY1NRSjczMTIyU21MYmpvOUdUYm41eGhoSkQwanVCTXVKeWhDdUZQ?=
 =?utf-8?B?NVZPUnc3ZmVkTUNPMVRxUnhia1hjc2FuYWJTZmRlRXlOK2paTytjaFlLMjRo?=
 =?utf-8?B?U29yNU00cnVtUmV5NHhDSGR0a3dzUVFPSFdoemdlRE8zaDBWYUZvS3V5bE9k?=
 =?utf-8?B?U0E4RDNxNnpacUxUUEtIaWpGOGpFYWtlRGJXcGxKTTY5VjJxVWZWZlkxdjEy?=
 =?utf-8?B?Ny9EVGFtVVdoZjZnVE1naDdmWnBYQzdVM3JqOS9DTG5LYm5DT01vVTdtcVIx?=
 =?utf-8?B?TlZEYTlpeC9hQ29acGg4MTJEdCt6UEFOSlRxenh1a0gzcU5aV3NQV0VLMDVz?=
 =?utf-8?B?bmlKdlZCL1RqVWhHQkZaRDA2Q2tNUjNOM2VDd2srN29vdGk1UkxtVWRUb3Mz?=
 =?utf-8?B?N0c5by94R3R3ZWdGVzBBSk1XUjVzeU9XMjFxcTFVcVY2RU9QcjIrMXJJejFZ?=
 =?utf-8?B?OUd4UkpEY2lLeU5MTS9BYlZ5TEZMM2F3Tkp1dkRoMnJ6T0pDNzVMNHVFNTNy?=
 =?utf-8?B?Tmc2ZkJtRWRuTzRZbHZVZWkrZVJUZUI1K1lnYmR5RDBpSFZjVzFwUS9OaTg5?=
 =?utf-8?B?QlhvaGNCY0xBL0gwd0x1c1gxMkVHN2lSSDJydExVUUdDSFNoK1JRRURxekJ0?=
 =?utf-8?B?VERWQ1duOWVpR1VxQ1FoTy94aThEVlF5cGd1NDAxU2ZGYkdGT2xRdXgybXZT?=
 =?utf-8?B?SkF2SmJ3TWV5cE5xaXJ0L0NTbEQrS0RVQTNBcktlY3p6NDlYTk03UWxPRGVW?=
 =?utf-8?B?dmVJSTdKTW9BRzdxSGI0MUtWMGZEZmp3ZjAxMFdzelhQVkNOSE5DNHBqNVpD?=
 =?utf-8?B?aXNIZFQyY0dhdXRkUHZsdHpTNjdDSWRKcnAvbTRZRjVHWDA0dHNEaVVwSlVa?=
 =?utf-8?B?b3V1Y0NYYmhFL3p1L3BKOEdsRVJ4TVVzWVV0YS9mQ0NQcEhGZ1VJYmM5RDZO?=
 =?utf-8?B?c1BhQmtiLzNxaUE0bWFtdGlZZTBObGpPWHZIMG9tQkhvRWdZMWpYQS9iUmRZ?=
 =?utf-8?B?TzlvL05NU21NQm5IQ0I1ejlFczI1bC8wbzJQK2N0Wk9QcHFzWkF5SDlpSGY4?=
 =?utf-8?B?K1dQVDZ5clR2TGhVdkdUT2M1c2dvd1VYbTFPajBRNnlleVQvYVJrbmhSNmtE?=
 =?utf-8?B?OHg4NjRoR1pQVHZuaVZQcG5DM29CM2I2YXk5aFVBMlRLZWsvYzc2QnVkbldR?=
 =?utf-8?B?eS9CYXF2Y1VZZ1cxYWFFaEViQzdtQXRReVd1Q0o0d2h5d29hdWF2ank4TnRP?=
 =?utf-8?B?bUVkZkxCdGtTRjVtVFBhbE1vKzhCYWRaeDQ5QXRWdFdtc01td3JzOXpUK2cz?=
 =?utf-8?B?NTB0VitEbGdVelFmdzJSWU9yU1p6MmlHT2pSanFRdmNuOTI5YWNralByamdn?=
 =?utf-8?B?TklVVkJuSldxazEyOEdRU1ZQOVRyWVc5R0dXRHZ1TU05Nk1HR2dmNHhLbmx3?=
 =?utf-8?B?TzJRd2ZDZi81bnlWQ3FNVjltSmdpZDdYQ0hnOGZTay94clVZSGcyNmhQakpx?=
 =?utf-8?B?bjk5RTg0Y3I1TXJFK0NtUkllOXFoN3RkVEg4dXZOeXRUcTNCV2FLWFRtVXJ3?=
 =?utf-8?B?RElRMmpYTUkvVzhPMm8waDdXT1UrMTl2RXdzUjF5OEdRUno0Y3pCVVA5Yjho?=
 =?utf-8?B?T2dzKzFkVUd2elY3ZHp5Ry8xR3NNMFM3TmE0Mkp1VFNiZzA4RDcrc1lDanFB?=
 =?utf-8?B?RjJoV1BDSjhkd3dyUHBGWmVNRjBsTTU3SUphYlNBZGc5ZUhvbjdFcHZFeVJZ?=
 =?utf-8?B?UTNyU1UwSURxbWJVMk42SWZtUEFaeWIzVjUrRVZER1YwRFV4K05MQ21RMmdG?=
 =?utf-8?B?cVRUcDh3VHM3TkIzVmxKT3JZdTl1T3h2ZVl0QlVHelQwMTZHZkNOZUM2N1JO?=
 =?utf-8?B?UzlvbXAwL1Z3UlVmdFFGVDN0WXBmNXhQeE0zTmhPRUs1N1JWYjZENHZYVlND?=
 =?utf-8?B?Q3RTQ2hHSUpYQVUzbW9mUngvZ2E5dWNVdlBCcWlYMm5XSk9VaU1XZlNNanIz?=
 =?utf-8?B?dURSUTRTdUNYWEpHVVJxWFl1T09yazJ4Y3hpUDhkZC82Q0NVUUh5bTNCUDdk?=
 =?utf-8?B?R0QwTjRvMTVHN21kdlhPanBLT1FzMGpNN2NBNEVYZHpiOXBzV3lhYjNKZWlh?=
 =?utf-8?B?YnNyemlCMGhJUWRkSVR5dTh3Y3BLSHdsa2xOWnV5NlV5SnB1UXpiaHRuNHpY?=
 =?utf-8?B?K1dDa0swTmEyLy9FVW5ZL05wanNuUVFwMFZKTVRPNUFZMkhOcHYzMlNoZEp2?=
 =?utf-8?B?MGYzbFRHWTBVdklDUzdobjRmWTZHc241VmYwUHN1ZWpQWkN2UWM0dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2442166-18cb-430e-247b-08df543fa429
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:54:02.4535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4rHs8KhdBPzPb5X1sGa2bGAi/7HEzxtDokVCumbpstqGH2AM3V0fwc2W0jhuqCds
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6646



On 12/7/26 08:15, Vasantha Likitha T wrote:
> Add support for the Versal Gen 2 GPIO controller. It has 90 GPIOs in
> three banks: bank 0 (MIO), banks 3 and 4 (EMIO). Banks 1 and 2 are not
> implemented.
> 
> - Add the amd,versal2-gpio-1.0 compatible to the binding
> - Add handling of unimplemented banks in the bank loops
> - Add the Versal Gen 2 platform data and compatible to the driver
> 
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
> ---
> Vasantha Likitha T (3):
>        dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO compatible
>        gpio: zynq: Skip register accesses of unused banks
>        gpio: zynq: Add Versal Gen 2 support for GPIO
> 
>   .../devicetree/bindings/gpio/gpio-zynq.yaml        | 12 ++++++
>   drivers/gpio/gpio-zynq.c                           | 46 ++++++++++++++++++++++
>   2 files changed, 58 insertions(+)
> ---
> base-commit: 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7
> change-id: 20261207-gpio-versal2-bf24db167dd1
> 
> Best regards,
> --
> Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
> 

I have reviewed this multiple times internally before getting to upstream that's 
why

Reviewed-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal
