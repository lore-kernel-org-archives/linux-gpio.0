Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798250026;
	b=qUxGvXpHcj0l/akYQ4dv1m82KRcxBn+EuGSUVXoFXm1haScGfVOuoNjv7ZBH7gAmd/IY
	 G4PMw733F2bsjgJqdReDx4pxHwE0WyGavvs7/I8ynprD9z00Fuqx61nu/fXkYG6gU4Gwb
	 v4o+TuPwDlQLNLwvvI4fhpRxxuvu6Otvy7s4k1rnGy9uH+xUZdcAZJcD8tbYjrvtLbZ7g
	 jVITSlg4bJdZ2PvrId30iHw74WjoX9wQedePH7EiejkaAPiyf+8xPZFJk5I+QwclO2lYg
	 TR7km+immSldgZ+y1E3izTcPBWTBzDChFV5tFDfsCoOWEkZl/L0rlHI2I3v0VtO7+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798250026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
	b=hdT6Jg7tHB1qs9PHSD9a5RxTQLUAx9Zsyql6TdTBFlShRAqRmqsbepdO9eHL7aGEZ3NQ
	 d7ii7eevt42PIFTD8vWMayujR1bY5IMtxBQUTQwKEJkIw7D4nl/ZeA7aAe3hbKcBEck4N
	 WFVY3XBkOlQ3PYLwTGQpANdGeI8Mzs3ekvm7IXBE3vD0OxPEkall0WXVNzpqpb2hd9gD4
	 gL+d0U3838HKtykiGmOrJ+mDLjWtfPQKzoOHcdQ8zjlGshN2EOQ1fKa/jPY2Z+E2MmXyr
	 J/imadcWNUNYO+yFGGwcJYuiKYg1Nmtsh/NP0dCIyvTEGf0JXTEW1gsRAJHhnlLs4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv0rhvY4;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE72606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 01:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv0rhvY4
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so3161126c88.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 17:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798250025; x=1798854825; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
        b=dv0rhvY4yVEl+elS0EU6VleZbvbDlZ8emmHelbt+Uw2kgSEhvWGpiwSFBwNoozbM6c
         P5fbh7YCVnumdhX85MzBQeGtnH06cfD0uQsH6E1Y910xmLHudtPWDZ71cpis5vZRn0yv
         YiKoLdepgkptvGLE1UhacEnZXHbPd6Sl+cxAuXy9rgcYaAS7BPIZnfowmaFzmrEwTUmj
         x7ovW3k5sQpR+hxacBpSDS+SVrFnej2MlNA5GIxituLXxPRbO0+ErJ/S3wINTTZC3O7x
         QZ7dSAFkgjejaQzK5zSldFX3FvwBXxJkAIeJfBuIpMpu5mop+uEbzQx7WUcpjj+LNMZK
         5Yww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798250025; x=1798854825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
        b=R+vu9ivzkTKLL6dnTUYPA6+SBiRDLhgo/4B3UT9d5BJGqgvmHRdh5sF6m9Kf8InpM2
         fwvXUQZUqaAGWWFJJOwTp11O8urn2I5eVMZC/0gj0c27dn3Pnv+l6EJkEb+TXp3vPMZH
         3cUAQt8R4UIjDojpn6A1RTbIVCB0SlUiRL6B7t8bf8yaASizkQLF+UbTrtK6LxAGMiVl
         7Fmeb0BDK2okR0B1FnWrv7IamkmhmMlbIuo/I2qO1SWveEQtPdIXhWqTo3nyuh5HULPI
         ipXSqeDSQr9Se2QSY/eEqgY31SLaqnuNHwOudjHy45b16Myq4dEKkNo0bIVbMRrs1EHd
         lU3A==
X-Forwarded-Encrypted: i=1; AL+hErFttmkwADLGVUiD8hEwEzNEQwJxdtsOA0G234PVOr2aZmJDE/5akPTcuEvKfbBuI49fRCwmvwnXq7Ho@vger.kernel.org
X-Gm-Message-State: AB4q+uF0C7i6KaTWAahILTx6ymLtG7RlloK5w5Go1aYxPrVJ2Lfn1oqP
	CZToIA3n+DW4ikOcGFLnegtjl5bGvzvyK3YCAXjdBHT07rbMCygfI5yQ
X-Gm-Gg: AZFdTZfce8FUF2DDMXZNXWJ/uiXJt5inFq1i0qUkBMp8UNchiLZrTDZI5zzH3JvfpHA
	9HcKFk3wBQiA/kO8lFs8LMFwlpzpP3ytaikkZVlWjh3rgVcJF1YqhKmtRSOvtgBdPmYhabnArT7
	7DkpoTvkPLzAQ11RJY7KlO0AxMy/OU41heb9dIDE02ispC3GjNDw0fGLFtcaGKAXWSlTZvfTJZ9
	XbCsL4GKf4+F1nrnirx8CRfN3bEHBG8J7+CEKnKXOIB0eeNE+cOum/hwh8sRoZ0ba49HY1WKTYK
	xIumQ2AInVrpoWeWnDQbBACJ4PytyqYfB/LU6Yq84aXtJAQcdtfmZiGNxZmlTUQHHtNWfaOT1m0
	xf7IUzeeTzG7JOlzTTcQu6lI7RgBmkzIeaxFJAcvzj8gOvFelKOYyiJo/4hSJAIXn8m5B5nQQn2
	ukB6vdIoulb85U+Am1qMx50oEWZq4HgwIaQbBBizRyx8XuIMg3yof9s8ORgn21tO0gtLIlXxmAJ
	iNcG4beeDoRkdjMwip+jSAVqIap9vHm/9e4Dulni09gV8Kzl8dqleTo68ZWgHnBd+UB7ADxgoV/
	BGhhUpiCwtgX/wrUeDHzUs1uo8w+QmJTbdyskrpqUfdC2e7VkqR3DWla3h/XoQZkqmN5TZ8ODsZ
	GXRiW47BMf9TtzfY=
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr12226421c88.31.1798250024883;
        Fri, 25 Dec 2026 17:53:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60731170c88.12.2026.12.25.17.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:53:44 -0800 (PST)
Date: Fri, 25 Dec 2026 17:53:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org, lgirdwood@gmail.com, 
	perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com, 
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
	pierre-louis.bossart@linux.dev, jekhor@gmail.com, oder_chiou@realtek.com, linusw@kernel.org, 
	brgl@kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v13 00/10] ASoC: Yoga Book headset buttons and GPIO
 handling
Message-ID: <ay8dtkVx5WH9_qut@google.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>

On Sat, Dec 26, 2026 at 01:13:31AM +0100, Maurizio Casciano wrote:
> The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
> TS3A227E headset buttons. Restore button detection after a headset
> swap during suspend and restore the amplifier outputs after codec
> reset. The companion platform series instantiates the detector.
> https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/
> 
> This series supersedes v12.
> https://lore.kernel.org/r/20261225223707.128843-1-mauriziocasciano7@gmail.com/
> 
> Changes since v12
> 
> Patches 3 and 7 changed.
> 
> - Disconnect detectors before their jacks, including replacement
>   jacks created after the detector. Check the current bind state
>   on each readiness test.
> 
> - Halt the DSP CPU before removing power. Recheck the loading
>   state across both SPI lock handoffs and start the CPU only
>   after a successful firmware transfer.
> - Complete deferred bias shutdown before replaying the cache.
> - Notify headset users on cache restoration. The headset path
>   reserves bias and cannot start DSP hotword capture.
> 
> Built the affected objects at each step on sound/for-next with
> W=1 and Sparse on x86. Cross-built the core and codec objects on
> ARM and arm64. QEMU covered jack registration and power changes.
> Separate tests with mocked transfers covered jack
> recovery, failed bias writes, DSP cleanup and amplifier failures.
> 
> Tested the revised switch and codec on a YB1-X91L running Linux 7.4 with
> SOF. Two silent s2idle cycles with the jack empty completed
> successfully. All three amplifier enables stayed low at the
> post-resume checks. With a JBL headset connected, microphone
> detection survived s2idle. Each play/pause press before and
> after suspend produced one press and release. Insertion and
> normal removal produced no extra key events. These tests used
> no audio playback or capture.
> 
> During earlier partial withdrawal tests the TS3A227E sometimes
> reported key 4 before removal. Replaying all three traces with
> both the base and v13 IRQ handlers produced volume-down followed
> by release. This series preserves that mapping.
> 
> SPI hotword operation and legacy SST were not tested on hardware.
> 
> Sashiko reported issues in v12. OpenAI Codex assisted with analysis,
> implementation, tests and patch descriptions.

Maybe you could have Codex do independent analysis of the series instead
of endless bounces through Sashiko? You can look into setting up
https://github.com/masoncl/review-prompts to get better review results.

Thanks.

-- 
Dmitry
