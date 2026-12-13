Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194980;
	b=bihh4AczOrzL8X43sni+6cL1f+TFTi/iSaDPcHfaknyySsOBr7XIs6BHadhkUYmz1DH/
	 Vo5yAVcOcpO52W4m+FLeFCvaHELQcyj3LDK6CVoSXaaKt+xjprZgVXC9Pjiz4T/G70xP1
	 H5kmbDxnobYi/ofnnJm/AD3wtsZrvX8fBRQHVD09d0/HF8gG16OeOBRszlqX46B+Mtrxw
	 lkd8m9rRl5Y9p1Hj8xRPv9x842XbebVNDmbkZudyYIiS0S8PC0BYsfFJaFHnv7T7HtKNv
	 ITN7Uyloo7UdecE5/Ov5CRcTLI5KqwWLfcCMGER0yWLAjA7IUsFEVmDBTPyGB2XdYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-WP-MailID:
	 X-WP-AV:X-WP-SPAM;
	bh=pzkCmF/EPaJipH71zs4kcvdX5ybPrfI60rndzy8xbcE=;
	b=zEzEv4Zay2jdEkKrNMbLKdfVMxahZLrCCK1vQmT/T3nRZGN66hKBuhIAMvsT/e7ImjxU
	 NWz0UZHp3a7YP2M9bsRjCuf0h79LkkV91gPaps2/O4k+19raz2uPA4drzbGMXG76LdWvn
	 Gq3a0eAdlIG/KgtdKw7Gq/KhknCyVhoxAwkIFyUbM5twVSPVSl8S6FDEhQSqRENRCGGyN
	 qjauSzcJFcn4mQm9bAa8/rV18hRfnyp8CdqKlsAQecjO9+SmadvDTh5kr7Q4rb/LGq+Ec
	 j8OnpJAm2R1fz3HZ8q6xJoMJOdTKdhn70I8QBeObN8/zA0aykcnOWnYj+b64TqYVM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=n0YkHxoE;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD17606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 20:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=n0YkHxoE
Received: (wp-smtpd smtp.wp.pl 19468 invoked from network); 13 Dec 2026 21:49:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797194970; bh=pzkCmF/EPaJipH71zs4kcvdX5ybPrfI60rndzy8xbcE=;
          h=Subject:To:From;
          b=n0YkHxoENcGNtLpFWp1IEvn85Yzw3n6dPDXMz9VYS64NuF7BDEicPpfi9ufNdX03N
           fERQPtp0q1g4OcQeIwzr+5nt6rnOFuKb8sxJn6/tkh74VjaynKVeIlb5mJfagGbFyl
           pjoJdaJfTrn06nB4oOj+w2V4zEL9aVAKKmjzrT8fCzoNcfqqJZvyK0s1OAxYszuxvo
           XyirSr+GmrIskf1YQkIjsrY1Ed7cHefUUiVdoNRZaeSsc/0CNs1ewejN9nIb4hJx8u
           tyuvcaoEAM7hlFBb1imEtt3ZXTDyvl+VfT8AP2WlSSN6DmaDE6qql13qOR+HwERMDy
           0aYWToNo+RbKw==
Received: from [192.168.3.224] (83.24.124.80.ipv4.supernova.orange.pl [83.24.124.80])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <sashiko-reviews@lists.linux.dev>; 13 Dec 2026 21:49:30 +0100
Message-ID: <93569a1b-ee9a-4212-964e-2a5cceff60c9@wp.pl>
Date: Sun, 13 Dec 2026 21:49:29 +0100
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
Subject: Re: [PATCH] gpio: stp-xway: properly mask reserved gpio on ar10 and
 grx390
To: sashiko-reviews@lists.linux.dev, linux-gpio@vger.kernel.org
References: <20261213202409.1152181-1-olek2@wp.pl>
 <sashiko-outbox-267218@kernel.org>
Content-Language: pl
From: Aleksander Jan Bajkowski <olek2@wp.pl>
In-Reply-To: <sashiko-outbox-267218@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-WP-MailID: b925b30dce8e72e44d43190da48a8583
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [ERNU]                               

Hi,

On 13/12/2026 21:31, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] gpio: stp-xway: wrong phy4 shift in xway_stp_hw_init() masks
>    wrong GPIOs
> --
>
> commit 5419c702190cde85ff011c66f791f553b1b011aa
> Author: Aleksander Jan Bajkowski <olek2@wp.pl>
>
> gpio: stp-xway: properly mask reserved gpio on ar10 and grx390
>
> This commit widens struct xway_stp::reserved from u8 to u32 and removes
> the gpio < 8 check in xway_stp_request() so that hardware-driven GPIO
> bits above 7 can be masked.
>
>> diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
>> index 78d6c78d4aab5..942ccfc16e26a 100644
>> --- a/drivers/gpio/gpio-stp-xway.c
>> +++ b/drivers/gpio/gpio-stp-xway.c
>> @@ -88,7 +88,7 @@ struct xway_stp {
>>   	u8 phy2;	/* 3 bits can be driven by phy2 */
>>   	u8 phy3;	/* 3 bits can be driven by phy3 */
>>   	u8 phy4;	/* 3 bits can be driven by phy4 */
>> -	u8 reserved;	/* mask out the hw driven bits in gpio_request */
>> +	u32 reserved;	/* mask out the hw driven bits in gpio_request */
>>   };
>>   
>>   /**
>> @@ -152,7 +152,7 @@ static int xway_stp_request(struct gpio_chip *gc, unsigned gpio)
>>   {
>>   	struct xway_stp *chip = gpiochip_get_data(gc);
>>   
>> -	if ((gpio < 8) && (chip->reserved & BIT(gpio))) {
>> +	if (chip->reserved & BIT(gpio)) {
>>   		dev_err(gc->parent, "GPIO %d is driven by hardware\n", gpio);
>>   		return -ENODEV;
>>   	}
> [Severity: High]
> Does xway_stp_hw_init() also need to shift chip->phy4 by 17 instead of 11?
>
> drivers/gpio/gpio-stp-xway.c:xway_stp_hw_init() {
> 	...
> 	chip->reserved = (chip->phy4 << 11) | (chip->phy3 << 8) | (chip->phy2 << 5)
> 		| (chip->phy1 << 2) | chip->dsl;
> 	...
> }
>
> Previously chip->reserved was u8 and xway_stp_request() checked gpio < 8,
> so the shifted phy4 bits were truncated.  With this change, a lantiq,grx390
> board setting lantiq,phy4 will reject requests for GPIOs 11-13 with -ENODEV
> while leaving the PHY4 GPIOs 17-19 unmasked.

Yep. This is another bug and it will be fixed in a separate commit.
GPHY to STP GPIO mapping looks like this:
vr9:
phy1 -> GPIO 5-7 (swapped),
phy2 -> GPIO 2-4 (swapped).

ar10:
phy1 -> GPIO 2-4 (ok),
phy2 -> GPIO 5-7 (ok),
phy3 -> GPIO 8-10 (ok).

grx390:
phy1 -> GPIO 2-4 (ok),
phy2 -> GPIO 5-7 (ok),
phy3 -> GPIO 8-10 (ok),
phy4 -> GPIO 17-19 (wrong).


Best regards,
Aleksander

