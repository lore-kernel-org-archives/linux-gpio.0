Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449949;
	b=r7cniuy6Az69nowvOtD8HwSyMWXlclZCYwxPeQIv1S28oCJWf9HU21c3MpbF8YvVhb0t
	 x95ea8/gEEy/S42ztiNmzbxstsSuko1KDqofmfsFmCSQv0doSgJrHO2Sv9afUNHpw8z2p
	 NalghfYcTIl2ZZ5tDn8/vpe4rwAv1ABlZoJIHcwtR7JJNL1q8VImmyfR3/djw9ZKTYaZj
	 TDWocxBhKs8d+dzTYg0E5Woctp3CIKdTJyWEPou4V3/MHlf3oyRcSUfD+v0ljjYZShL8i
	 xs9nLy3Qw16bPLkpqt4IMh+rmZxK9SVBi1S/mbHxkSp/QzS33hbA6Qcqz00kZ6AqQ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449949;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=XaQ0FpFF3KB158mI5bUCxIQGlntYWKP1kXmhLhHFEZM=;
	b=33iyIXAZSJpzDYASGK471M3vH0zbMGZApKVOOUdVPTz+87wrl5P0ZxHv8N7fsJ+8ZneV
	 vPxtf2tJNOWh+rPlQqr+UuwkGWiS49jSYRCNoqimMogSAumXatjDzNJT3WAZXMWp+cTHJ
	 bIoYZJmczIzJGREXZ7vyokavR+358TQEaSHHg2GV7vG7dcACgGjlvhulyIOyKqw+vVmMt
	 z0AwmDbeGxILGO1gchr0SNc5w08YT6CQMxkeGZPf2jA5ueyVfRefT/+PaCltXmrrg943x
	 645FA9O1QnFlMykYE1vvKpEpCfEHHhtxbinIl2r1qRdDzQUzzMzfSzDnhrHZuGwbnlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bFz2/rYX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30818606A683;
	Mon, 28 Dec 2026 09:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30818606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFz2/rYX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798449949; x=1829985949;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=XaQ0FpFF3KB158mI5bUCxIQGlntYWKP1kXmhLhHFEZM=;
  b=bFz2/rYXNK4Bz4rTYCRBhAyDaDKBHT+uTXkttZFVaVe9X7QIrUR2SGxI
   /EZF7kAuUcsHbw8OpfgzkD5aoK9hc16hQFt7K6eIyAfbOF6FBAlZXHIGy
   AAv2Ocri6DhrnLBrdhYeVkCGLhyw04sYZwMqgjNNJYOKvu+bYgMPjYrGA
   Vb4W3Qlq7bh2YgxxcuNg7RRMSwyDKZm6G4i5sM/Kmv5fKPekpeVLf0tk4
   3q6Hvtjnsfwa0BCK7bFy9FLJWYU6GhV7Qgmaufn/f1AXuuuL3k4sagCj8
   c2j+bf4YTnGLAWwdPFk2YTMyyWWQfMvM+0Af2sy351cykK+bHN/Q6W4ww
   w==;
X-CSE-ConnectionGUID: 6qQmSuWGR06euLIB73yHFQ==
X-CSE-MsgGUID: QQxwOi5XRmSR9LOXTaCOsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7299163"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7299163"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:25:49 -0800
X-CSE-ConnectionGUID: 0q0Vc+hxQxuIL13yCQ7JOA==
X-CSE-MsgGUID: DxkbGMfRS+WC+AKskd6QdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20076909"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:25:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 01:25:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 01:25:47 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.52)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 01:25:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bz5KbH/ql4ZPT8Muu9CfefpDIWQdlLXs4xMPBG3U5jZjTjLq66A9opExQXCWvJp1sAZz5dPK7CvK5pbSpY+7sM2Ik64ApKmmtqLkNval1JSMDZPNIEtLMZPHe9jKJHzD2jC1zWacbigpUWRPqYPM42giOkxAzOEWPp/AhXKEF08pia2TJmFaGtmbGoSS5tvoVnU/HzEtXtlG8DRK20C+8xDvklHWRXlHF4nVkGFtbqO8vMItYDfLo/TVoAosPxjVIeyVaxj9NAeKyKZffzPkLHV8L6chZqC0K7fOC56Oqzm7FyzxXiFV1xCka3FBWFMQqk+vM/I45s7fX6SQAL4mTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XaQ0FpFF3KB158mI5bUCxIQGlntYWKP1kXmhLhHFEZM=;
 b=jRg/Oo50GWZSHe9m12k7Vm8OAf/Yy3WIKs5uWfkP+1RddkQjGGXAWNyqFvBtmvCHjWHjlAOJDFzSiaN1JuJdZ8qyEb14NPO65IoZvYQXBqT75o9Kj/ZVFiCNJVkUSupyvBd+IZVQYf/g+BCqJ28aIRhaDjNne8smavhhaf9/KQICVp9sBZ/fKOweHEI1qUYOpg5rUHwfC83DSFwiXXdZBhI786xX0Efg8AZidTTlPu5xE8FNOS3lTq3V/DFe1gkcgHl0qEIaMJq7dSFbaO4YzoiWnnv9Q+dqVc3/ADZu8wRYD1GIpp2o5BQjPutGucnifxfnBJNZaK0tBJWqW6Qa0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by CH3PR11MB849673.namprd11.prod.outlook.com (2603:10b6:610:364::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:25:43 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:25:43 +0000
Message-ID: <6bf3b8b9-0ff9-48f0-91f1-11b2a2d2fba7@intel.com>
Date: Mon, 28 Dec 2026 10:25:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v20 10/12] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Content-Language: en-US
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
CC: <Markus.Elfring@web.de>, <lgirdwood@gmail.com>, <perex@perex.cz>,
	<tiwai@suse.com>, <peter.ujfalusi@linux.intel.com>,
	<yung-chuan.liao@linux.intel.com>, <kai.vehmanen@linux.intel.com>,
	<pierre-louis.bossart@linux.dev>, <jekhor@gmail.com>,
	<oder_chiou@realtek.com>, <dmitry.torokhov@gmail.com>, <linusw@kernel.org>,
	<brgl@kernel.org>, <linux-gpio@vger.kernel.org>, <broonie@kernel.org>,
	<linux-sound@vger.kernel.org>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <20261226215405.1641970-11-mauriziocasciano7@gmail.com>
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261226215405.1641970-11-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VE1PR08CA0011.eurprd08.prod.outlook.com
 (2603:10a6:803:104::48) To PH0PR11MB4952.namprd11.prod.outlook.com
 (2603:10b6:510:40::15)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|CH3PR11MB849673:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b39b2e6-3d1a-4fb7-ca51-08df64c48ba8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|261223233116899003|376014|366016|7416014|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: FyIENd2eDZk3qGQf0Ssz+69/amzUU7wcQQB7YKIO8r5pn1AzBaKWSwEvTccsDE3aRQlAhfHhaCDhYizQE/Q5oRKSQXxB6Nq7NyktbEHAmT+JXpwxsZJxKz45Z/lVj6yPmENr6iISD2tKQbwN3vMJ9zg4oRTL52M4Coz3qxMjwkL1ogEsP9D2fE7X7AsrIGujmzk3RbpuE7KUUc/ORsh6NjtXw3/CDw55D6uzndoQeav1+MxkvJzhRIGO4x1smPOtkcntup7Zak0H00q4Ryl5M1S65+NZeM7sbNsoOSTbv3QAX0ie/cktyQJmAyqVxnFc0vWkQfj4X7uqTuMSXIzW6eOAIVP3WVY5o3HtaR536cbAmpX8DSn81/AtSJCm755EcyfdRG0GMWnC8RqLMYYaOqqGYa7zAwa3miVinyIHfV3GHKhftCCPCm2oiMExtyHxB9Me7iyeXTtSDTxjbIO7Xg1Ho4PKjtseHB8AYxzeIR8r0LKE3TNmH/8/JEwIFHsSfP+vIGveLkbxweAnOpaLtO9jaCW1cWmVwtfPx9v4NpJXWBgtKRLlvUGnQeHMs1b7xejKJnb8GGipl6XoRl5s8plW+Ift/4BYqPw8OROIpJRTuDJYHkHXj3P3hRoyIj+S
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(261223233116899003)(376014)(366016)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFVvbDJYTjdhWVl6YlNtKzZlWHpvVjF4QVdQSVJndnZWTVRPOW42ZWN5NFJQ?=
 =?utf-8?B?WHVvZTgwZVpWeFEvTnB4cmVyMzBrVS9KWU04a1hYWEJPTjFXZE9wWmlJSTZ1?=
 =?utf-8?B?T1VNMFFIaEd2STZrT2tiNEQrSmowUHlia21iUitjcktFZ1RGWlQzL3JEcHMz?=
 =?utf-8?B?ZUZ0NVVKYXRSV1FpbGJkdEhJN0EvcXI4S0xDVytsS3QzVUhOc0xHL1NaUE5H?=
 =?utf-8?B?ZEUvUUYyaGJ0b0M5MWJKeU5ITUNpUUpOWlFWMk56dTA0UlVXa0NQczFnZW9a?=
 =?utf-8?B?NGpUMUFsVU44NkNIajdjdmNHdXpCQkVqRXBmSWNwODZpdk9KakhERDVxWDAy?=
 =?utf-8?B?WUE5UGtQVTZoTVp2NUl3N3VEL0JvSHdHUU50U01kZGFudGw2aVRJQjZJcXBs?=
 =?utf-8?B?Y05remlrN1M1TTBoRnNtNWFLK243QmtzNlBUV2M4cG1uSEhWaUhBZlZvc0VO?=
 =?utf-8?B?V09jQ05CRllMcXZVd2kwcDNwQktqOXJZWkpscFFmM29iN2ladkhVZEJueWtu?=
 =?utf-8?B?Z1QrcWg5Y2tybjFkaWRldGNMQ09oNExRSmJvUG1oZVdjOGl1d1V6QUROZFV6?=
 =?utf-8?B?cVA0OUxSZlBoMnAvY0JvSGt0RC9QcngzUmNDZE80Wno1c25PSFRsT21MTTMr?=
 =?utf-8?B?VmtINVZuRlRHTUpWOUtaaFBOanh3SW5USXdTT3RzOVVHNjFJSlF0TTBYb0pF?=
 =?utf-8?B?UW5PcExGa3Uzc2VFb3c2a2p3aE1GSUo5bXk1WG5wU3J2WmJjSnVKWStNYlhv?=
 =?utf-8?B?WHA4VXBRNUprc0NyVjhCVWJxQm1XSng3LzZaVWRYSUNTalg1VWJnUFdRdjB1?=
 =?utf-8?B?d2xGZzJ4YlBwTkdUU3YzMjhMcTVWaHR2ZSsxcERNYUZMSmVjVjJaZVJqdlIz?=
 =?utf-8?B?MXZmZnRiVDJoamI4WFZnYm1ldlZrUjE2VldzYjQ1UFFRbGt5NkkxeGtNK1BZ?=
 =?utf-8?B?bUNiQVBmOVpSK00rZ09rSWp5ZjlpVGNMM1dRYXFnSHVWSGxCQ0FNdlF5bm4w?=
 =?utf-8?B?eXZHLzgwcC96eDR5M0tkekIyelpQUVlXVE05cVJJRUN0MmZoNEVSYXJPTFA0?=
 =?utf-8?B?ekloTC8zVHBxMXkvODc2Mk9oaVdocU56NVQ4cnNNWFRVSHpMT0tFVmdWTnZs?=
 =?utf-8?B?M283endRejMrckFLYS8wL0xrakFBOXIwWEEvd3pLSzlkbmh1bzJMYkZjVWZP?=
 =?utf-8?B?azlQbUdtZGYxUVZOZ1grL1ZtKys3aWZLenczT0JCYTk5YVI2c3FFVEo3NEVW?=
 =?utf-8?B?VEdXVmUxc1NXTmpDbFdWWTlXd1dtQStqdFlVM2d2OGhUcWx4UVBlcFdLNjhU?=
 =?utf-8?B?WEJKSXdCdkMydVBDS1hLa3dQbkpyeU5lU21UUHpjN1lNRW5XMHR5aHp0QjZs?=
 =?utf-8?B?aGhOSEF5emFnTG9uWU96Wnk4Q3JLVDRSUzlnaVJ6MmpGbDZlZVZEUURNYVBw?=
 =?utf-8?B?ckx4M3ZQM3pDalFVZEtIWmp1dWtNM216bjFvR3Z3VlloNmRibXh6RysxTkkw?=
 =?utf-8?B?SllhU0hZZDhPdy9VNzZ2bGVMRkJWRHMyTzBKQ05OUERFSUhxc1pENEVaTmE0?=
 =?utf-8?B?bEtzb0w2TTZkbVkrSTRnNmNQMmxLRXFnaTFuT1AvdjhXVE1uaGh2dEYwUkFx?=
 =?utf-8?B?dHFOeDgyS0RXRmtrUHlFb0xFcTYzbkRaMzlrajZaK2djZFJ3d0NLSG5aTk02?=
 =?utf-8?B?TjF3bGVOSzV0UWo3cjNCZ3V6eFBTK2M2WDNVSW5PY01PLzBZSkpxQ1FLMmlF?=
 =?utf-8?B?WVZTeUlnWjlvTGNISDlxeVpXRHk5WUNKZC9HL0dJSDhpc05JSFdUanZTM3g1?=
 =?utf-8?B?am9zVzB5VzRTVnFxTDRSU0xDUlBnMzU1cmZKOCtkTzJTZDdlZHlVbHFYOCt6?=
 =?utf-8?B?SmtQZjdJNWhDV3VuRkdqaUdaa3VETUQ4T0JlMkpQakJJaDB2cTRwSC8weXd2?=
 =?utf-8?B?SkFBU1dFMGhjeDBwWnZNTTJzajZHQk92eC9PRy9pQURTZUVXcjdwZE9CMmVx?=
 =?utf-8?B?a3pFYXoxbVdwNXZ5ZEdZT2ZlcHYzS1EvL2sxNnFHQ21EdE02Y2hSNDhnRnZ0?=
 =?utf-8?B?STB2bGlwbjVSendXcHZyVHc0NWVPK29PVXloMWU0QXVGVUJqQ09ieW5wN2JC?=
 =?utf-8?B?NW8xNnV2R1pxYm0rSFp1c2pWbkZuQjhmUUE1bUxlUW9QNEJXNmlReCttMlEv?=
 =?utf-8?B?ZUl1UGFhaCs2d3BrZThJb0VBQlZLOUJqM0lES1R4aldTRmx0eGh0RVN5ZnQv?=
 =?utf-8?B?cHorWmZ2cCs1cWtNRUpkaDRXdWxDbDV6ZEFmVFZ5SXE1ZGNrTXBabUZyY01U?=
 =?utf-8?B?TEZoSnBISmFOMHBLOFlWbE1ZVXpIeVVBOVFKRm1HV1VYOE5jelgrM1E2b0t6?=
 =?utf-8?Q?LC4ijqZ42UpO19qs=3D?=
X-Exchange-RoutingPolicyChecked: JLwz20CeMcuyoDwfjIGtxhciEnGfmyNw3IeMKvKa0ZTvdb/7yLDLtUYGG++IHYCrHuxFWAGqbz0oc0EJQ6JG7SFjxm4KFmNnI/kD50+qv3Q1GGajoGWVx19ko0h1Yi8t4IyrB3IminEhDwnUmaSTnT1/ElDb2aZYWxTF9Lt6CTS9Y2vd4bSGRH8s/VpycGaoHk77NJgh2I0pY2y2QUxiL4rY2a/yBYWKuQnrHDtGr3OwEilz7rQQYPORlusSKr4CcDL1nq49OCQWd83pl7/IWkDuCX7t4qpw5hKd8NXfW9V8cG6rIg49j+UI1duthItY+0T+1UDMRomZOfJ6YvPxJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b39b2e6-3d1a-4fb7-ca51-08df64c48ba8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:25:43.1777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GU/nxMwWcDWHkrce9CRUK/xiyNvTU7kcUKPZ2O0w4TYxIJdfKEDykMhyd+4/oyu3fPFY5Ffbp5F3y0OzwxdNic0VSCG6t6Bg1Y+ovUT3Lt4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB849673
X-OriginatorOrg: intel.com

On 12/26/2026 10:54 PM, Maurizio Casciano wrote:
> The codec and machine driver replace each other's ACPI mappings.
> Let the codec own one mapping table on the Yoga Book, including
> the external amplifier. Keep other boards' mappings unchanged.
> 
> Request the external speaker enable at machine probe while the
> codec's ACPI mapping is installed. If its controller has not
> probed, let the driver core retry. Deferring in link init can
> leave the card waiting for another ASoC component registration
> when only an unrelated GPIO controller is missing.
> 
> Use a private software node referencing the codec firmware node
> for the two remaining outputs. Get the descriptors from the bound
> codec at link initialization and attach them to the PCM runtime
> device. Card teardown unregisters the runtime before the codec
> GPIO chip disappears. A later bind gets a fresh set even when
> the machine platform device has stayed bound throughout.
> 
> Propagate GPIO registration failures on the Yoga Book. Keep the
> provider powered across component rebind and shut down both
> amplifier stages independently. Require DMI for the mapping and
> retry a failed cache restore before acquiring the amplifier lines.
> 
> Serialize rebind recovery with PM, including IRQ disable.
> Recheck both flags inside resume before touching hardware.
> 
> Drain deferred card resume before tearing down the component list.
> Cancel both codec work items before detaching the codec. Recover
> pending RT5677 state in probe and mark the component resumed through
> the same ASoC helper as normal resume. Other codecs may still need
> their resume callback after a successful probe.
> 
> Sashiko identified lifetime and ordering hazards in the proposed
> platform quirk. OpenAI Codex assisted with the code and tests.
> 
> Record the loss of register state when other boards power down on
> component removal. Reuse the resume path on rebind even without
> system PM, before the first register access.
> 
> Serialize PM entry with bind and unbind in the core. Keep the
> resume worker independent so it can publish D0. Run the optional
> fallible quiesce hook before changing power state. SST continues
> to prepare its jack through its PM notifier.
> 
> Disable the I2C interrupt before non-Yoga power-off. Reuse the
> suspend bookkeeping to balance the disable on successful rebind.
> Only record an IRQ after the request succeeds so a failed request
> cannot cause us to disable another device's interrupt.
> 
> Restore the volatile DMIC2 clock direction, IRQ pin function and
> jack interrupt enables after cache sync, before unmasking the
> parent interrupt. Retry each register independently and report
> persistent failures without taking the entire codec offline.
> 
> Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
>  include/sound/soc-component.h       |   7 +
>  include/sound/soc.h                 |   4 +
>  sound/soc/codecs/rt5677.c           | 164 ++++++++++++++++----
>  sound/soc/codecs/rt5677.h           |   2 +
>  sound/soc/intel/boards/Kconfig      |   2 +-
>  sound/soc/intel/boards/cht_rt5677.c | 228 +++++++++++-----------------
>  sound/soc/soc-card.c                |  15 +-
>  sound/soc/soc-component.c           |   2 +-
>  sound/soc/soc-core.c                |  39 ++++-
>  9 files changed, 282 insertions(+), 181 deletions(-)


Well, that's a bomb right after Christmas :)

The patch updates or refactors the framework code, codec code and
Intel's specific bits all in one patch. That's a NAK. Reading the commit
message alone one leads us to the conclusion: multiple non-atomic
patches bundled together into one change.

Please split the changes. It's good to start with: what questions my
patch answers and shape the set based on such list.


Kind regards,
Czarek

