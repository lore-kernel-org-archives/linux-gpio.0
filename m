Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717897;
	b=XrAZ0H8dTLuyfmXoFrRIKqPndn4FRiaY/3+PvCDsbd+2ajok/dc64FbVyT/ncZiRdabA
	 aXm7ovzi0X1bj25W2mQoXwzRi8978kTZ5bdasoeYYyLyRyL3tl+Iymf7w1lichgqEGRyv
	 M1NNR/VY+PfYljQWTrcpF7sbXo/h9jdv4wxkD102b4EDMnTP1NvHwJC93+z7jaOXhhnm3
	 GE46t7uD2yPKp+u4PG2mRJ1M/QkcyP3dRZYHkRI/IZAvfpAgPOfGxL95zwBihxEs7UreH
	 5Amgsufj/b/0zgj1C78GickCBJoK2h+C3gOLGCl9m9pRtVKoko5947j89dV5kaHOtcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717897;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Up3B3i3ZN8Oj8DMNzT8tBWiIIzMge0TvY0O25Gn5HTc=;
	b=EJcNPz2MGJY1IO92WfxE1zQH4OTP3Y4WfURI8FqbHiNPcZz2Hqv98yaMeqiV1TOwO0Tv
	 mOm6LEH58eS96T1Q8dFIxEBdsY/F6BgUa0D7asGC5MAzHSN0ZbbVvNCPpTdXMy0K/u4bV
	 Phk6BWGc8oypPy+wsTmKG2pqsMR5tRpF8C4912QsFvTf5bBPbLGogVemQGkVzAwwtL5kB
	 ouE80cvZ8o6H3+rjZkiJfcOsAVdQCKqKpd4NeAQigkmbXN8deQ+g+Z14C4cCq1SJYaOwj
	 /C4ms2ZhCnB/i5mU37KiTDWtYvUs0Q6WLTrYTiHnlzHPN9rVSZFPtkWEWjSTFmTbsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vW0bg4tI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAE2606A330
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 08:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAE2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vW0bg4tI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9F6FBC08C92;
	Tue,  8 Dec 2026 08:18:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1BFDD60259;
	Tue,  8 Dec 2026 08:18:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9ED4D11EA0806;
	Tue, 08 Dec 2026 09:18:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796717892; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Up3B3i3ZN8Oj8DMNzT8tBWiIIzMge0TvY0O25Gn5HTc=;
	b=vW0bg4tIMDZW+MUM1t2JYfs61x17InYrqWnjicmXwU9FaQ392+CVRa5Va90d7urRox+t6N
	u7IkuryvehLZVWG8DbxO4GCVMbWx9f6AuSYXEtUumtZsyH0byuZWzybo27EJtWe6/tmFZ4
	QRghYVKCMTI9uBaQ+5Mt6hka05bt/qE4MlzQkicf0LqXjA2mB0XlnMYh+9kZ2vi9RoOU5T
	q+GUwRjFYU/+S6FujBFyHFTP4NkqFZGCpbALYjzl3MeKmONncb1sB5aFt5gLaNBSP2G2KX
	glOifZ9Lla4DEkHyfDGA8NrzixtDqCL8x+LrGy7l7j5ZKhe4gD+iTfvXCkOj1A==
Message-ID: <bd0e922f-da59-41fd-ba9d-0d6901e6ed7c@bootlin.com>
Date: Tue, 8 Dec 2026 09:18:08 +0100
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
Subject: Re: Up Squared Pro 7000 (UPN-ADLN01) broken BIOS?
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 =?UTF-8?B?QmlsbHlDaG91IOWRqOWNmuWAqw==?= <BillyChou@aaeon.com.tw>
Cc: GaryWang <is0124@gmail.com>, =?UTF-8?B?SnVuWWluZ0xhaSDos7Tkv4rnqY4=?=
 <JunYingLai@aaeon.com.tw>,
 "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
 =?UTF-8?B?SmFzb25IdWFuZyDpu4Pku4HmnbA=?= <JasonHuang@aaeon.com.tw>
References: <KL1PR02MB723976B817F54AEB9785B51D9FDE2@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <anl8TtJweGgob1kp@ashevche-desk.local>
 <KL1PR02MB7239DF2E12270CC4B58F55429FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aoadazG84iGSWCuI@ashevche-desk.local> <aoadmbnFae8C4y3q@ashevche-desk.local>
 <KL1PR02MB7239A0882DE535296B4ED5249FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aqRF9CrO42-_nwMO@ashevche-desk.local>
 <034a8506-f158-4fe1-af61-ff821744a63c@bootlin.com>
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <axcDx5s-EBzDcTNm@ashevche-desk.local>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axcDx5s-EBzDcTNm@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/7/26 8:07 PM, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 11:27:50AM +0000, BillyChou 周博倫 wrote:
>>> -----Original Message-----
>>> From: BillyChou 周博倫
>>> Sent: Tuesday, September 22, 2026 11:30 PM
>>>> -----Original Message-----
>>>> From: Thomas Richard <thomas.richard@bootlin.com>
>>>> Sent: Monday, September 14, 2026 4:01 PM
>>>> On 9/11/26 8:18 PM, Andy Shevchenko wrote:
>>>>> On Thu, Aug 20, 2026 at 10:04:13AM +0000, BillyChou 周博倫 wrote:
>>>>>>> On Thu, Aug 20, 2026 at 09:23:43AM +0300, Andy Shevchenko wrote:
>>>>>>>> On Thu, Aug 20, 2026 at 05:19:06AM +0000, BillyChou 周博倫 wrote:
>>>>>>>>>> On Mon, Aug 10, 2026 at 04:17:43AM +0000, BillyChou 周博倫
>>>> wrote:
>>>>>>>>>>>
>>>>>>>>>>> Thank you for your feedback, and we sincerely apologize for
>>>>>>>>>>> the
>>>> delay.
>>>>>>>>>>>
>>>>>>>>>>> We are currently updating the BIOS to configure the HAT
>>>>>>>>>>> connector pins to GPIO/GPO mode, which will ensure interrupt
>>>>>>>>>>> support
>>>>>>> on the OS side.
>>>>>>>>>>> We will update the BIOS as soon as possible and share it with
>>>>>>>>>>> you for
>>>>>>> testing.
>>>>>>>>>>>
>>>>>>>>>>> Thanks again for your patience and support.
>>>>>>>>>>
>>>>>>>>>> Thanks for the good news, I'm looking forward to test it!
>>>>>>>>>>
>>>>>>>>> The updated BIOS for the UPN-ADLN01 project with the HAT
>>>>>>>>> connector pin
>>>>>>> configurations is ready. Kindly download it here for testing:
>>>>
>>>>>>>> Hmm... I can't login there with my @intel.com account. I suppose
>>>>>>>> that share is only for your company. Maybe MS Teams will work better?
>>>>>>>
>>>>>>> Or just sent an archive privately to my @intel.com address?
>>>>>>>
>>>>>> Sorry about that! I’ve updated the download link and fixed the
>>>> permissions. Could you please give it another try? Thanks!
> 
>>>>> Thank you!
>>>>>
>>>>> Sorry for the delayed reply (for the record I have updated BIOS more
>>>>> than two weeks ago, but haven't had time actually perform any tests).
>>>>> Today I tried to use so called GPIO 11 and GPIO 12 (on 40-pin HAT
>>>>> connector) as input for the event generation. It works nicely. Also
>>>>> I have briefly looked at the 'pins' file for the pins 205 and 208
>>>>> (Is that correct mapping? I took it from the _CRS of the respective
>>>>> Device object
>>>> in DSDT), and also checked the whole list at a glance.
>>>>> All seems much better now — no [ACPI], no [LOCKED *] flags were set,
>>>>> which is the goal. TL;DR: I can confirm it works for me! Would this
>>>>> be an official one or should I wait for the official release and re-test?
>>>>>
>>>> I have a Up Squared Pro 7000, so I'm also interested by this fix.
>>>> Please let me know once the official release is available.
> 
>>> Andy,
>>> Thanks for the update and for re-testing.
>>> The BIOS you tested is a pre-release/engineering version.
>>> We will provide the official BIOS release as soon as possible.
>>> Thomas,
>>> Thanks for your interest. The same BIOS fix will also be applied to the UP
>>> Squared Pro 7000.
>>> We will provide the official BIOS release as soon as possible.
>>> Thanks again for the testing and confirmation.
> 
>> The official BIOS release for UP SQUARED PRO 7000 is now available.
>> Please note that this BIOS supports both Intel Alder Lake-N (ADL-N) and Twin Lake (TWL) platforms.
>> BIOS Version: UNTWAM15
>> Download:
>> https://newdata.aaeon.com.tw/DOWNLOAD/BIOS/UPN-TWL01(UP%20Squared%20Pro%20TWL)/UNTWAM15.zip
>> Please give it a try and let us know if you encounter any issues.
> 
> Yes I encounter an issue. It may not be flashed, it complains "ROM file ROMID
> is not compatible with the existing BIOS ROMID". Note, I have previously flashed
> your tested BIOS. Maybe you haven't tested an update from it to this version?
> Or is there any other steps I need to follow in order to make this flashable?
> 
Got the same issue.
BIOS version: UNADAM21
BIOS release: 5.26

--
Best Regards,
Thomas Richard

