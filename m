Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=OXagbFfwvIoDis2vapQZMmoBKDiHuw6QytWEVnY0MRoJzuPCuZBQHwqnlfc18pSL9raN
	 xxXCc6ZLBm/8cII2maxgx9YNYBNfjGLuw2NnftlARmTCl3UtRR2kJskr2Y+9PpHq6tiCU
	 WteFeRNEaWMiZjQA9/A1lQg7XwwZ21Xtsq8hE6EJXB0azCC2Nynu52yvNWOpCxGgtfpa/
	 kO2q0mnKhUxiB1D8KPff08cnzK1omFQ4RnqqONqcFr2CGB6CNjRKAIUKWvmw3SqzI7bx8
	 u+TvmZ3oS60VmLtLmpHBpthGFOhkMHOr9v0EomRpmCRmspZggmDCZoxQLqsFK8QSJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=1c5hMRqzX+GcMTqX8M6u1En+ummL10mdnSkPs1Gx769yUm81H8JNhOxUEA9LLuGVrNdi
	 nDdgq8wtgRpxSsy3HADQyYN59/D+0mFHaayAuWmpqLER0qLq+Lw00YkwXIyU2LsWGOQdZ
	 PF4ZJ0331C14e464dlfgdtsyh5GY/1qb2XTx5Q+v40adO6RIejkK4QhmCEkGoVR8F/1lu
	 TGaOMRzsiN2rmsX8QQF6KPEgkAv1cWj2zrLL8COFDz8ugeLzsKB00Zs2zje26ytnfVWqi
	 zdvooh87T4DhpA82PgLc0lqAycLY6dLO98Ism8x8SYhZhvrVgHqDodUm6nlrfU4xyqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63332606A698
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63332606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso1628979eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ldP3t6nRgVVz78OGSXowpjrVCiZoXYe1X6VWOEj5zq2/bL5I3togjEMZpsUAdrnoNd
         qeHU2IazxBDdde64QaZfd2/NzsjzP2Eg8s8LiPvcdsDFUFRGpahuO8q+vy5ARFIeLkgK
         cHFn4Z+R+5ngdpIFpH9LtW9murd+fXNTKIZT/l7WTjWk3C3Aycl0zPuiDChexRK3hy7A
         q6GMdORa4m3f/WmMXI9G6YD99miHO2c63z81s88nvLha4PQPUW/uyE8JVlAINe0p1pko
         ca7pEKSOGAYdS8WiXsjNHT/y5aHkz+MuotNfAJyfThZy3N1u99CiCC3sCtc+kw1I/Bue
         Ok5g==
X-Forwarded-Encrypted: i=1; AL+hErE7n4C/C2MtkHoowzDV39aBeILRzRIcqzW8wcHJvuUNaVbTgIh1VYaK5SGWDMZX1G9eubc0j9mg1rXw@vger.kernel.org
X-Gm-Message-State: AB4q+uExOSu4hggdtvymx7X0ikYsyiEC+YiB4myFNYh7yjcQK4htPkWe
	wE6DOzB4ZroEoa4pd6YnXQKGAyjSXUafSOnQO7S647URTeziAhN8Ss8=
X-Gm-Gg: AZFdTZeaWGNen+MFkYDr4sZelhobC1HAANw0a88op0n+BkedIufgPWMM0KT8kUWaNHN
	ky4iIsS65CkFZf0FaH5eEe4ZLkmqJrI7eE3zoqxA7QzN0BSfrstOpxr4UNzxOzv9lzp5zyFDNlf
	W13k1f+wG7dv2oepAS7g/R6Ah0asqLdSluNz+klhPXp0f6WBXUzR/00ZV1k876gs8CETyceDjMF
	79GRSneu6ovQwvcmKg25nbCA7sWqcFkFor6Cj6OvSpcAM87kmbBt3Jhre7B9vzLKjOk/j/MHkaW
	VF8Ud9M/nZ7KFVielhY8SPdRf7RAUv9NCxPwaltc89+VxaFCud1b9TtkBRbWtiDY5PrEO9D600h
	QMmZCShasZPo73nFqcDOARHlnl5ey03xcOm1wJwpKdJ0k62o1nXI06PqJhbCA2C7QxwXsJzI7w+
	DN7bjS0vuCi0Oq/vnwoylMU25l3GN5b0jA+pVeZAPqa9/nxipP6Qm9vh7xxeWjGwAQux4p3B+Kq
	S7buqxwB0wJsrJ4LpaBIJPjX7oldm2pe9BAs7AJj8leAOiGXOAhAOI+YG+WvytovaBfyeu1JQ10
	rkqSTliOxv3oSUgpDvm8o1EKAEaPwA06TG/AFor2BEFzlNyyJ+XxaayLZ7JUKQ==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

