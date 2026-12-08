Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=LRaukImQdZcVyxltkRbqkijlAKd5ZmUw6c6ER6BPqt5MaBH8hyKUQRg0qmF3DprtCV/N
	 VhcM/gY4qQeo3JhlimrRqPlXTJJeseAZ0qBFOJ7E1ATrMITSuO+J+Xl+zoT51PF1FIy5H
	 jeVplqV7PGYTGYrJyJIfbxtUPDGLIS9X/0iZmkgekxcSpRX1+W8RGAB6KV/+9g/GBOPi2
	 cr9gRLJ5u+LxaHrk8jqv27CUlvRc53bVgrNhC0Ez2y3iWAgxtCvOD7pUOKnE2v2E6L+zV
	 YLBXUr1EuGPvaLXWQYdJ9huOryqoLUpd5XVhwjMH+Xg8iZhmr6kNvbp505bfnQkW3OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=T1QGXHJLGA5CZRr4Rue3D16hjevcRpQQe/NRk7QGV3p0zyT9lu+6emtXjoDM8DFo9l/K
	 K3weGKvdBFusUjpWWEDNJShljXyOb40f3QlQahKCWMCjciLLySlZ6zVTkdIxkyfJCFHIi
	 rx7Wt9yYwioCEoo7sCM8AnmuBlCHZ/3MTTu23IwVQDiI8Yl7ac1ZJqQpbGHwyy8BBvhow
	 WV+MoYRJeN3X0+VJ0mMk5D44+lxr2xa+zXedJVjoCjA868QM2Zbx9EhyqY6K97eHq6Z+Y
	 X/QZFNznSL5nKCvqG12OGhQGrB5XGxL/EezFtoefbaBvTSD868edm+8xxpGyUBwNqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D21606A33B
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D21606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso7682450eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=mcnQGl3UYepdLMQ61kpOCAiVMyW9pIOXQSATUa+Rf8gxxH5TkFQ6+uOM6TChAwuPMR
         e27bI/bqkQ8SQz9fhug83gF653koSwgIzuUnCcGkhgbJXmRuDdW5dmZiq24pk/FKA+Q3
         4w3UhA2m5FuFpcKeTiO6qHhNdRxTglC3rvhCeaTzMLl90u8cpDegg4mWXM10rv7axe0Q
         bzNUZ+8R7Yrx2L1ZUOnrGi8smG9teWN7W9KniOr9EJyHvoHoxd90T9mrZ+Bzd4JAlmV6
         JwilKaq5DsnqHdB1GZlhvIxDSwm9WUHwDDSgLWPNxcas4PGBkEKPDnBfj0UXGdagGRfA
         x+5w==
X-Forwarded-Encrypted: i=1; AL+hErEry8dW69MbKlLy7xkNv2mb74N33KQ7fuwntvyrtzDxsTcPHAVgu6641fwOO/828MYIwvoXx+pLfvX6@vger.kernel.org
X-Gm-Message-State: AB4q+uHFmURqX2uCuTfz4zwMcIDx80nqzWiNrDmXDyCtsX1OAxECzThR
	ZNHYt0VAKt7N3DyyvS98jXcxS49X3nyOjTPhCcdmslFAJMtUFzsPYZ4=
X-Gm-Gg: AZFdTZcGp8uxzK5nAlFKLvwZ5nwz8TTHlyRnW8+L11T2t98WJkANPpWI4nYKjGWUKjB
	lUvx9MfU7z8L4wLEFvgnxZVrbyFYqz3U4vVcqNvEaIp55j78G9BYvZ9goUfVkZ0T3T0auFF+Prj
	/gHgItVXxUPkkHTHmL6Z3rYkd/vfnEpfqs+kTlPH0l8xxgdAo5cqeaQK3VbEGDi+yg37xdR78my
	KmzajRyqVBCCMvk8KfMzywW1LrJDl56uLtv8JHTX2ALUxfcug4y5kAo9NJQC1V42KXf4/pY/iAt
	tj4Szxa5ZXI7wORESNf+ClZ5Ue5QN1p6IHFv2FIC4+fdQQ45AL8At8j3v+ybBZTZHcAV9sO5TAG
	8xGCS4JCPVxLmGGLiFBYW6dNtJRV9yl0uN/0pHQGpS1ajNelvGvU/RU5A8obomluZATjM031qDN
	LZUno0iLSO+IiQiqIYd4kgZQ+xkCYUVam86IYUEeiefCUEiGS0cUOtbm+vn+f285LpAMcjbPfT7
	P0MrDztdsQBGvdWOHKWvAwyENP/uJCTRmrEiz+DfWtztz+5sv0DBfHOS01t7N0OtDXsTzLRrQOJ
	IzOM+KtSYZNrQFWz4UTDdr6hAcKnR6sUSOnzulCdAAhcAcZSsG5kxbNVCptDzucj3w==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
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
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
