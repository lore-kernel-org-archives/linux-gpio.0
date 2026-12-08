Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=nVsEalxnYbO9eFzFVuP5INajkXyJ78bothKKEk+82EWqw9xLpcFSGucXlZlY6vi7glME
	 b/mwomOxa6RAC6raIK+CVeHqLvwUHNFbO1NBzgU0gJtrB9EQMqqbaV1Gy6+UzaGT6XL5p
	 rxz8m65lzKTCmpE4riBA/Yx+45HwH/L2uFAwuybHzSJykBrwbkeEcxBeK0YesRz6SpS+6
	 aPT91HBJAImW8TmwKZ7Omdq9a3PirDENUnKAGG/T39A0JgyehOPguYDlH1/eX5cxjDEgG
	 bKdNxgttz6X6Hm4FICwYMY1ftu1G5HcJSfEeqMb+z8I13NO7boKH2ltBUzBa0ytg8Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=wroH//JpMiOda56xjUmIhESs0ngMUJwNLPZGyYMa1RG/pe8ERKlsBoO9rT89WCdX0rDC
	 sKNALT0KM46Gp2DyzmP34CcUhRydX9MQG/o1hnmPPPhmOyB3qEKA6ZXm5UNYOFauET1Ao
	 uMX5e7XTQyEpFVQ97KfgLRdeb/06X708HeV5B1eybv1pJ9zqMcujnpgTNRBrGAMk/IOLF
	 ophfEVKgO2nyHbl+2L+R1u2Q2DPYLxRJnCAq4hxtBWEBlLgSG6VqqsId2E1rCpWkozDEZ
	 IAymxSbnreRNWcwvcqRc6qB1v9yGAKLnjx5gaIDqsUffPdf1mDPfIKMthw8gk9wabhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA25606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so8944040eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=pVdr7TWbtWXQqI2/muoe/hC1NmBDrtcX6N3w8WbkoVuGEHhXXHAfODuMnr7LS+c4kg
         rI02arrb9u8BOVmMMiehcfRoVPqrQgCfp3BzQmXsxV2NWEckaehemdexgf7eXTOUgFak
         6M0eh4RGmqFsK7dS3y0RkaQZndCmT+zUQaJSMl93yyNXH5kuGtS/tSFDxD85dxPUJr14
         CG7CBBWB/G/8LRoSyOqB2EKsKk0d7kYtxZonRfdLbnAQW2zxmj2HNCSn7MxsD7/y/NP4
         iXQcmtYYYTnqmlA976vEpjuL4cSUENbmMfnVkw4soEVuRFyTY67IkOsBinSIN23XlXlX
         xA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=ZaYS1Db8tMCvK6SHfkq/JvctfNh0g5UHpfBlMPZ8wgrqWgGmcgRQ+lHVGHU8rg4Pj4
         8RNlOGpLIyD9unBpoo0giEPInUrqu0VunYkhTr1/UwZyTdf1w/UGpial8E5nKCvwcwyR
         43l0Ci6mv7ul+peHqlbj0Nn4aKALWYpkvBLjMkAqI+nuZPzqVV3OG+8MYXb5Usqr+tL0
         MofSxe5O+tsifA+QOs9DvKftsh5ITdbJ4UIhOw5cub7ehRY3oygLJqjWi8Q5ZIUIx3Qe
         O/O5R6aHu0IhOIR+pcs2w3sg1GZEo5ZyUDU5k1gRPf1Ekpr9nvG93KCTtBHqhHLMVjG8
         pk+g==
X-Forwarded-Encrypted: i=1; AL+hErF4kZkG9QQbLeiMJfIyZu5v3MteOc/YvWk86RRyYyGasicrhV1amVODx/XbKfuudDM94qAgKAgVXZ3q@vger.kernel.org
X-Gm-Message-State: AB4q+uGZU+B/zNOJhVtJXMnB7DrezkWa6z3dqvM2wdKpHi+rRHsCbg90
	xp12My90rBZxwYIyPwnzEcwBWy0FVAp8pIWE36s4oGAsNMY5sG1UyKM=
X-Gm-Gg: AZFdTZemzgRnoQxPIlbXSmZNui9AToMPYsuwK1Ab2nucnzrSmJvVJ0cm8sjz8L539kR
	Qj3LYpTSYvzVpcmJtnwEF7YvSFjPM/3gV+9zDwXtLSpe4lwA1mVhDN9C6tG69f/iYBtL0Q+TTcu
	kK2h/U0Wzsrh0aCDySVlzbPyMzoeSxm3WHgXdhlsUvzxkz0ch8o5yhPrNa7/kELlEtzcwvUg6++
	w4o+ZFJf/EW1Nebgws6sfjhfAmhIuLMRrOobxgyKiqMdmRrDmM/Tc93mGXXReKOZJjlJP12IF1C
	RvchYClcpIngfKutTe30yl5AqQ1M30v6EcNjKZdRWLwTTMe/U2BqumT2AVga/+2Aq5UENMAD8Bd
	4F9lHg4QgndpEg11lmmRWvFKdxAJyYAMCe/BHEW3//WUCse+1CbBwzmbK1adbIg0yUZwQ4hWnrr
	YDy0hpVS0an9QrTTB+GDasPuSxa447kQsyxaHE4eQqn+sg3W4BD8C0HolqlE5/A2GWz6Is0j8A2
	qg9s1D6sCoj5D0ShT4KTtuBcH0F8Rb7VslhztnMnHKh0cLkO57FMvyT/Sg75JAIqilD9JyPaY3x
	okT7c9eYWiNqCw15Lldxyxc0lsAMil2scJnK9nU0TARz2aha9CmOizDHviXz9Bn/SGk8xnJ0aX4
	hsgGrIqKJ9W0=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
