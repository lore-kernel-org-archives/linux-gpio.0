Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895707;
	b=y8XmD8XzwJb/cWupkthD7nzBt2awdZIGszQ4pUpvL2iNjNjTAhmnSRiNOooGTMB8jVIx
	 5kBfDdB4OC0u9G0uWvSoAhJ/d32RqwuYPXt8uzWvpYji4BamFzSD7lZLwdMjCIUURkHkq
	 9yaBqHKw0plnavk1MtW8K7DDziEFChSAa3iljh68FjjbRBYScqAOxp5NYYrouFCWfJeAp
	 NLbowbHgkcq0yK14CZ/30eJ6fcJPX2fR+tHdxw5jX819NHdDfxL4gcppDIrRlK/BBZhiN
	 8AZ1iEE/sDiyxBfHgiqwOjMe58YwlaR/0C50JNB/WePonMpH0YQZHJPB4758536TZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
	b=N6qQDYImzF0ind6Uav2KqM56oaxUxMkFAicag/TgoTw51Il2/F+WgxpJL9v9rIsQtjeD
	 wa4JERr9+BQkUs73VlvGQ3KTdduf8UKNDQLAcVPiE/8LNIZ9Ncs8jE1q+ckJv16neiIFA
	 gw4iqKq5UtxVC0LRA1FSCTdf2PtxypA3xBJYlCAiFUGEQ0389oIxfVQQoL+0hOky1bPit
	 vtxFlEwWuwsUFlfzXlQynu9kh9uMGSTo8nd3qxozcQPWocIqCBzCpmoM31t6xIgJT6lTV
	 XxlLmOqBm2v/4BN/tZvJyhIqyNTnfdzIBSEchXtqtQBXw53goMSnpK9YQjPWNJOm/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWT2TUR;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD46606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWT2TUR
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso12193135ad.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895706; x=1797500506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=raWT2TURrm5GsfozSk2k50Gdg6g6sR3dq/aomu3N5QqUasivh2tvskH3ska+xICPqU
         YANafBVE8jMrwI+w8fPL1bX1uADv0OkFaHx0uM919o9+U8QqvB02RxJEpCOeeKZtFzkx
         jyGS80RJuaIrYWOY72nznuGGrqcq5lg5s+1jF177mjY3UwPsc+C+2ntwsbvsHPzQoqeA
         Ir4MRXsbUN0bbDTDXiWMIl62xs+2+jpEOgpnnzWA4KfS5HiORGVMCGqXW8T6JTDsiaAa
         R+Ur5ryVZoWN0ylUv1l+85N7K7XneiftHQ2zIl1l0wnL/fLLPBgavla50kWykUnXd7if
         hSoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895706; x=1797500506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=iSAp3J7cK6bRFaRBGXQ8jw1bk4e71R1sq76E70NV5MFHbb432ONYg3xpXgQPBzok1o
         aYH6NlGyXWr8jctd6TAR2SDbgCW/hzxfYYfLZ2QbiJOF59ZHJ3gzA7WTuGJBQAhef473
         nKKJ9PXeh1xJumjK35gC5mC2zNRXrXzFcysGb7Yk7ArLA+UuCcA0k8BzeL47Dh7zMvgK
         xqLOYC50V8BM6PrblyjKNWFVCXOQa05RHkXY/AtPzVMDIrzu7WXX72zuj9uN6UcASbGl
         0lGMBm2ggO8ZSwO7vUZqBXU6zXghUYeuCoMdoSb8X9HzvEI4YYeWkEZhKzI6cVWwX8Wc
         X7Pw==
X-Forwarded-Encrypted: i=1; AL+hErF/O6iusc1IWMNVaXOjjnNHQJAoP6EASWa/iMglM/oJv9IS1aSE3IgzLSGYchuppt5NAgcHIi/7G2bF@vger.kernel.org
X-Gm-Message-State: AB4q+uG14ZLdj1ojyqX6H4oTRXpznTzI77OvFUj8glmDTr8jDIwWpQmO
	JL2yEW1qFP6I7NIQduyUt7ElH29Nx7BGs8G4kn8MzmHbgni/XOTJ3dtksUibDsKQ4g==
X-Gm-Gg: AZFdTZclq6RLOMNLmhEPHYg4F00E7LIiVk7c43SXx5qVh6N6JOfXwiCwfARE2V5Ga4t
	+eO8mnTknGJPFeL4MW86C1U8ldoqVHK7pp0bxHI8vjdBCLUGscIluD5mPLxdMBiSAHD9lAymdLN
	mEDQgbtmQg+4pVo00jkdOlaeSUOGas4naOj3uRf4Wf7U8JREERybrIPs4vwYAwm83Jli/Z+PvlE
	0+NTjP+hBsjnq0tPzpwiKD2uhBLqfNu/tkP2WG4PQBGxMTp+Fok5aNZ/L4DoTPsmwsdJxTCrtp0
	P5boS+nDInMyOXA4UXEkhfGwaOXh/YEhKdcv6utrq9fP8k/xt2lX2mBKmogdDQ7UW43826BXnf7
	USKXFlaBzG/15lduk0HC0euBSwFbmukZ3MIFeNYBGuMJUOD4gKy6zEGhoJ0GtltXtGPZ4FbBdB5
	Ad4+t7Pd55ZM51iNaFQtTihcZFYKKENhE+IaNhBgHeBucOT84JbD5evIpEyQvEcg34eudOsTBpp
	PvHjEZci6420Z+2meU666sw768/YdRQtngCEPczZzTISdzgHbsTVY9sPXu9ozawYFGV3XFcvhpa
	qZgEtF4EBdliCq2bOugX1pQF0P7mqiUPGdKV0xKsYW44d9NyrXW4dutumnS6yqDw3gPdIJyjEEx
	cuum+NuvUCAyzJnwuvS/SexAf/l0nSN0xP/K4QXLz
X-Received: by 2002:a17:902:e788:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f42c55e88fmr54329695ad.19.1796895706593;
        Thu, 10 Dec 2026 01:41:46 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm36450655ad.8.2026.12.10.01.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:45 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:39 +0700
Message-ID: <20261210094139.870791-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info> <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau> <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > If a revert is what happens: can I ask whomever will take care of
> > getting the actual fix upstream to Cc me on any discussions and
> > preferably include a patch re-reverting the defconfig change in their
> > series?
>
> Sure. Can you maybe quickly mention which "defconfig change" you mean
> exactly, I looked and was not totally sure which one your meant. Or
> James: do you known which one Bart meant exactly? Then it would likely
> be good if you could submit a v2 that with a second patch that reverts
> said defconfig change for now.

Hi Thorsten,

Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).

I think Bart was wanting me to include a revert of this revert in a v2
of my onboard_usb_dev patches, but I don't think that works: the
onboard_usb_dev fix goes through the USB tree and is a candidate for
stable, whereas the re-revert belongs in the soc tree and should not
go to stable.

I'm happy to send the re-revert to the soc tree myself, once the
onboard_usb_dev fix is in mainline.

James
