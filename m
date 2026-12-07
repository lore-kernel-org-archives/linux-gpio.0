Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601951;
	b=Hd3BgwxW+OPh9DawEoft70QLj4kD/8OOc/xGarOQifLWXnCL8futeUTK6XCkS2yufGN5
	 chJx97e58rPnWnbFGnIveUmPSxNuVERXBs/1lRxqHrtyUUb8VL15NSLJWekdxB7x0qTRM
	 OYyfkn8SAPPU3Jcc0bh+PRE9AktLB3FHoGqLzlob00jLGL6f3qMtaMBfIc+HlrhjOzBIM
	 kYCN5EzzE+njEuTyJISM79qlSbs4sxILInK2sJQhoXVHdcd6XcIC7iOeqy/uL0q4ZzzIT
	 H8B6MFOd5KBQt0HatXJ3w95bnP8oyqs4vDoUKNoBgLqVukO4IZjzyO6CAs+gvWO5hGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
	b=RbtYrKs4KV8xxV6IeFSy53rrBhhaFlMWnrkbnFkWgqmUfJTBQxKMJ9TCsz3iXF5zzFp0
	 2o2g3PZvzg5ZpZBDMm8WdZIVNvrf2+SN5pvaBNxJzotP89mLVDbkRhH68duTZ+24GOrnu
	 FinxSdR3C/IZztxMURItXimOMZ6EWKM45a+lwg4d22hJWD9es0ZnRzrc1qI8GQCpZxVr5
	 SDk4S3iHl8fZBp5Xtzv33qyMHRHG/F+3oogLUpyiHLSl0uAZX+TPVLQRtSE3oytlHGeQC
	 3CDDcBEQ4CaJ9rUzDVL+ydqzdtJtA0/u99gFPEzPVzLN+ATlUm4LON+7RsxOi9Vt32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avd9O7OE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125AB606A31F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 00:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avd9O7OE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso15584825e9.3
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 16:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601949; x=1797206749; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
        b=avd9O7OEBuZyjfc7wgfo1SfON8ljGHZdWB+owCZ36iyDKsISnFQ6zC3R7mMtKPEOUi
         ok34Qe8D/UGI+X6uq0lChpYPDaYC3fHrIqgWjI+0k6cZfSS2fa87m9pwv39RoIt3rBq8
         FqG5OUoM6vzbNrgCJjOUc4rGQ5I8C+RtEJKx2Nlf0lv6E/bazgx8GUTbne747F9l0Vfu
         7GRxivOTy7idyFzDzZP/azNQ31CJIbVDJGbm0WY2dmTv2r5bEak8f13nTQr3ysrmlZot
         d1JvRA7ec6eMugc5FXwWcvkYQq8csGzJcLpgmah0ViHLo3cT4HLfuUrpy3wsV/31k+xh
         aWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601949; x=1797206749;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
        b=0UySt9nV/6kDdgapwiAz39fPeCMiAe4xi9uPNHI1Sk3t7/5TKqKByywm8PTg63anE2
         EwaHQWdo7K5Qgml5+gzNDVUZlH8AeykJPRVXADv4Va7x5U88yW9Z1UOm7SYNW3F9fs+5
         /vDp6lSQak9C1Oed6KBzoyeT0HzCK7b4K6SQyIEpPs8fh8iDBaJB1ZoD57c0LSKclvjN
         MMLlXcFvn0jYDFafFUvrsXUbO57hbmSsAf0eA7wxaXrmff4IgGSeH2hNSIR1h2OBqA3A
         6ESQhoqxux/ehc+MDiqGzA/GnE9K8dQxi8MXzL0KNPjYzSQQmvYCydlkab1fX0O6GrWz
         2daA==
X-Forwarded-Encrypted: i=1; AL+hErEH/buIWY0em2P/iibakI3OPv1/F36UiKypqMULjLsdIdpv+qsDBvvVumEMAsVg4CHDQ44MzWcmRfpx@vger.kernel.org
X-Gm-Message-State: APuU4Z/YBmNzOq4eMtJT8VjHSo5s0cnQNaHFSgTFzZsbg74QxO0wcOGw
	xsd7gpeG3Ch+N4FF2++FGwVVeJnr95N37vrmuLMlLiOcBWD5+8Rks9u8URDKGg==
X-Gm-Gg: AZFdTZdEsoxx3or/spewYVRR8fA817+Ewz6GRHAsuODdihiiCP98X3YqvcZVgOQ4OQz
	uBAzlHs1boG5fHsKdqMX3kzu2gvGVdz/OBKWmSuJF7vP3FdPo2W6dqY8YakxoeN1XzWFhHIc1dH
	s7IQp0SVEsGFNwggaXhi9tAj4uZeOK58pqusMt51mKanU8jNML8pE7rIFgFWNPUVBmwo3svO7Kg
	l1ogkR02l7rMEJYp2KeLRXvPmXRUZVZYejTpGXgNstVJ7MRO/Hanu5WDgt2otAeDILRwx7cXcTJ
	r5ebfcMvwCkH0mtsAo6tZ4F+xK5TXI8pIdOsq1Q1tpjXpNAuV7GIuT8PEYtYfCljeljyWT49Mcd
	9SPmuCabHNRzVc3DixbbKSyV64uO3IjdUUUZSJLqYb0frpSEQKMoiwrOGG+y9F5tbL0ZHOwT8aw
	nmrkYdtHEZWxpn7r1n0aU7RKa21Z6qR4Lkk726OVEWDy4AQqWwgEfQm0A+2byQ30CyJoWgSwW2r
	/6TTA9K2hYo0sJfILRGVurgIP1J7F7YljwGPQUEalqq/EAZeAx6dIB9XKLmsds1+uLng9bSrW/Y
	pVcKR/od4kot7unzRMQi51hJoEgYHX24U9QSKn4HbqQdNyyINlkfN3N8mInf0ywX
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr194899235e9.26.1796601949364;
        Sun, 06 Dec 2026 16:05:49 -0800 (PST)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm236825835e9.10.2026.12.06.16.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:05:48 -0800 (PST)
Date: Mon, 7 Dec 2026 01:05:46 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add SM7250 TLMM
Message-ID: <20261207000546.GA132320@pevik>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
References: <20261204141059.90918-1-petr.vorel@gmail.com>
 <20261204141059.90918-2-petr.vorel@gmail.com>
 <00ce2e7a-b411-46a8-91fe-b65f272e0a40@kernel.org>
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
In-Reply-To: <00ce2e7a-b411-46a8-91fe-b65f272e0a40@kernel.org>

Hi Krzysztof,

First, thank you for your time and comments.

> On 04/12/2026 15:10, Petr Vorel wrote:
> > Add device tree bindings for the Top Level Mode Multiplexer (TLMM) block
> > found on the Qualcomm SM7250 platform.

> > Assisted-by: LLM
> > Signed-off-by: Petr Vorel <petr.vorel@gmail.com>

> Please run scripts/checkpatch.pl on the patches and fix reported
> warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
> patches and (probably) fix more warnings. Some warnings can be ignored,
> especially from --strict run, but the code here looks like it needs a
> fix. Feel free to get in touch if the warning is not clear.

I actually did before sending (I do use it for kernel patches, I even recently
contributed to it). And I verified that the ones reported are only strict ones:

$ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-sm7250.c
drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument reuse 'id' - possible side-effects?
drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues
drivers/pinctrl/qcom/pinctrl-sm7250.c:91: CHECK: Macro argument reuse 'offset' - possible side-effects?

which are also in many others, including a recently added one:

$ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-molokai.c
drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument reuse 'id' - possible side-effects?
drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues

Sure I could use brackets for i: (i):

-		.ctl_reg = REG_SIZE * id,		\
-		.io_reg = 0x4 + REG_SIZE * id,		\
-		.intr_cfg_reg = 0x8 + REG_SIZE * id,	\
-		.intr_status_reg = 0xc + REG_SIZE * id,	\
+		.ctl_reg = REG_SIZE * (id),		\
+		.io_reg = 0x4 + REG_SIZE * (id),		\
+		.intr_cfg_reg = 0x8 + REG_SIZE * (id),	\
+		.intr_status_reg = 0xc + REG_SIZE * (id),	\

which would silence MACRO_ARG_PRECEDENCE. I have no idea (yet) how to silence
MACRO_ARG_REUSE. I wonder if it's correct or false positive.

> Please use scripts/get_maintainers.pl to get a list of necessary people
> and lists to CC. It might happen, that command when run on an older
> kernel, gives you outdated entries. Therefore please be sure you base
> your patches on recent Linux kernel.

FYI I do use scripts/get_maintainers.pl for kernel patches.

And this patchset is based on next-20261202. BTW I always wonder what to use:
latest next tag or qcom's for-next branch or other subsystem tree? And yeah,
when I don't use b4 I could have at least mention on what is the patchset based
on.

> Tools like b4 or scripts/get_maintainer.pl provide you proper list of
> people, so fix your workflow. Tools might also fail if you work on some
> ancient tree (don't, instead use mainline) or work on fork of kernel
> (don't, instead use mainline). Just use b4 and everything should be
> fine, although remember about `b4 prep --auto-to-cc` if you added new
> patches to the patchset.

> You missed at least devicetree list (maybe more), so this won't be
> tested by automated tooling. Performing review on untested code might be
> a waste of time.

> Please kindly resend and include all necessary To/Cc entries.

I'm sorry, I checked only drivers/pinctrl/qcom/ - files from the second commit
(a silly mistake). I see, of course, qcom,sm7250-tlmm.yaml (file from the first
commit) is maintained via devicetree ML. I added the rest of lists
(linux-arm-msm, linux-gpio). Sure, I'll fix it in v2.

Before sending v2 I want to check sashiko warnings (I'll have look on a
downstream DTS of a real phone to double check ufs_reset).

Kind regards,
Petr

> Best regards,
> Krzysztof
