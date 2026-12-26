Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308621;
	b=m0q8IwZ1pzkqdFmkMO1LIec4VmrbrFCi0kK+09pRyo0plsf+1uNKlQoqX4NL+BEvZqcN
	 sVaUyO/axJFQiPZowsdOuJr8OrjwEhAOYGJyN+D+GzUdY+jwZlWEmUnVv7m6YUagsPH3g
	 50uYkJKcrCxC90hgPP20M+Vz+GzDanUuxB8SNZFdsDseyyRPBzNfDQ4TMXysNh3eYrkAZ
	 Y2abysMdL7mV+Duw0Fe6L7dkaj7xdcOQa+mN9TCuVQXi9c5gaZlItqktard+I9GAFwU9r
	 7IeGFNriRSoiVT5tP7gG6WgeOnntMGv7pCqR7XUoVD4Y0I2BxEM8KZoqcRB8aJS/W7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308621;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jdMrnHsreztcKvcH/LLSUmaXAx4vYkHdTlbBGYV9w2A=;
	b=KtauENm+zM62Tb6AY5Z3sbgb/XCRHJ/qoyzTyfyNE+m6F700VA7Y3885dhS1sHkkFs5b
	 Soe7XFT4/vkXr42I963ZybyCxOK4DkZ+Ame3+pGCuKEaULPGJ9Lswb838CcIewfq7HvyK
	 14TLy2QT4ftrwSaWDL3G3EpWps8dydL8jy+NKuzqXtpCdhScH9ZrIoNlozI+gyEmTNSgg
	 h9YAsg7MKTyisQGk/DZ8ThqY8moWNXq3t1wd7K2I5X12QqS5Ul51dx79g8qw8IInNXoHQ
	 p8mYR1JS+J7SYegjmokoW1KBQAgMhfL0HoqFSjV9qFpH4q10hlb1x32XB0VBE2UbEjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MaEePSrL;
	arc=none smtp.remote-ip=95.215.58.113
Received: from out-113.mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C44E606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 18:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C44E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MaEePSrL
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UkxACvoLHrqnSenns5HxBma6gKGrq9IcQLfZnrz5UUg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798308618; v=1; x=1798913418;
 b=MaEePSrLirTbeIfKylBimufat5ijxbUwMhokLSkd0miBIQtWoW56WeDqE8Lu2EZJWhxTpf4N
 KZ6jxBdQogpCQ761Y93CVqlqqWvTEGtSI2Gx9mW+lxlFDOnAcZWOPaf1uZ0Zr6a3unUnaRxFhdx
 0lFnGdnH0yc5fsqg5p6YI6CU=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9a6ff0a51718e8e2;
	Sat, 26 Dec 2026 18:10:17 +0000
X-Mizu-Trace-ID: 9a6ff0a51718e8e2
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 19:10:12 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 Trijal Saha <trijalsaha2012@gmail.com>
CC: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_5/5=5D_pinctrl=3A_samsung=3A_A?=
 =?US-ASCII?Q?dd_zumapro_SoC_pinctrl_configuration?=
In-Reply-To: <sashiko-outbox-289115@kernel.org>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-6-trijalsaha2012@gmail.com> <sashiko-outbox-289115@kernel.org>
Message-ID: <913799B8-953D-4C38-8476-6C1016CECB98@linux.dev>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 26, 2026 6:14:22 PM GMT+01:00, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [High] pinctrl: samsung: active dev_pm_ops alongside syscore_pm breaks
>  sleep/resume
>--
>
>commit d8e9fcc25c0c6df24c45406df43414eba97bc33b
>Author: Trijal Saha <trijalsaha2012@gmail.com>
>
>pinctrl: samsung: Add zumapro SoC pinctrl configuration
>
>This commit adds pinctrl bank tables and wakeup IRQ chip configuration for
>the Google Tensor G4 (zumapro) SoC, along with optional syscore callbacks
>to save and restore bank registers around the noirq sleep phase.
>
>> diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c
>b/drivers/pinctrl/samsung/pinctrl-samsung.c
>> index 05d7abd75af27..6124fa184530a 100644
>> --- a/drivers/pinctrl/samsung/pinctrl-samsung.c
>> +++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
>
>[ ... ]
>
>> @@ -1256,6 +1261,12 @@ static int samsung_pinctrl_probe(struct
>platform_device *pdev)
>>  
>>  	platform_set_drvdata(pdev, drvdata);
>>  
>> +	if (of_data->syscore_pm) {
>> +		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
>> +		drvdata->syscore.data = drvdata;
>> +		register_syscore(&drvdata->syscore);
>> +	}
>> +
>>  	return 0;
>>  
>>  err_unregister:
>> @@ -1276,6 +1287,8 @@ static int __maybe_unused
>samsung_pinctrl_suspend(struct device *dev)
>>  	struct samsung_pin_bank *bank;
>>  	int i;
>>  
>> +	drvdata->syscore_resumed = false;
>> +
>>  	for (i = 0; i < drvdata->nr_banks; i++) {
>>  		bank = &drvdata->pin_banks[i];
>>  		const void __iomem *reg = bank->pctl_base + bank->pctl_offset;
>> @@ -1331,6 +1344,9 @@ static int __maybe_unused
>samsung_pinctrl_resume(struct device *dev)
>>  	struct samsung_pin_bank *bank;
>>  	int i;
>>  
>> +	if (drvdata->syscore_resumed)
>> +		return 0;
>> +
>>  	for (i = 0; i < drvdata->nr_banks; i++) {
>>  		bank = &drvdata->pin_banks[i];
>>  		if (drvdata->resume)
>> @@ -1374,6 +1390,30 @@ static int __maybe_unused
>samsung_pinctrl_resume(struct device *dev)
>>  	return 0;
>>  }
>>  
>> +/*
>> + * For firmware that resets the banks in system sleep. This runs after
>the noirq
>> + * callbacks of the consumers in suspend, and before them in resume.
>> + */
>> +static int samsung_pinctrl_syscore_suspend(void *data)
>> +{
>> +	struct samsung_pinctrl_drv_data *drvdata = data;
>> +
>> +	return samsung_pinctrl_suspend(drvdata->dev);
>> +}
>> +
>> +static void samsung_pinctrl_syscore_resume(void *data)
>> +{
>> +	struct samsung_pinctrl_drv_data *drvdata = data;
>> +
>> +	samsung_pinctrl_resume(drvdata->dev);
>> +	drvdata->syscore_resumed = true;
>> +}
>
>[Severity: High]
>Should the dev_pm_ops suspend_late and resume_early callbacks be skipped
>when syscore_pm is enabled?
>
>Because samsung_pinctrl_pm_ops still wires samsung_pinctrl_suspend() and
>samsung_pinctrl_resume(), zumapro runs samsung_pinctrl_suspend() both in
>dpm_suspend_late() (before consumer suspend_noirq()) and again in
>syscore_suspend().
>
>On s2idle, syscore callbacks do not run and drvdata->syscore_resumed stays
>false.  dpm_resume_early() then runs samsung_pinctrl_resume() after
>consumer resume_noirq() and overwrites consumer pin and EINT state with
>the
>stale dpm_suspend_late() snapshot.
>
>The early dpm_suspend_late() pass also calls gs101_pinctrl_suspend()
>before
>consumer suspend_noirq() arms wakeup interrupts, prematurely switching
>wakeup EINT filters to analog and writing a stale wakeup mask.
>
>On suspend-to-RAM, samsung_pinctrl_suspend() runs twice while
>syscore_resumed skips the second resume.  That calls
>exynos_retention_enable() twice per wakeup controller for one disable,
>leaking exynos_shared_retention_refcnt and duplicating register saves.
>
>Skipping the dev_pm_ops suspend_late and resume_early paths when
>syscore_pm
>is set would avoid both issues.
>
>-- 

Will do in v2, alongside any additional comments from maintainers.

Best regards,
Luka Gejak
