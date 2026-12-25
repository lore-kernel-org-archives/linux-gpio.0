Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195351;
	b=VePF3ZnkYsFf73G7/kMDbe1vXEJlkknzpogswIe+MhNUt5OGxge5feAqXlEjSt7Bst4u
	 p79+AInKxv8mLmJwCut1pbJ/FrNJXdGLudHlz69U+94UqDOoinB9dhLayMkm83XyjgZsm
	 +sQ30MF1AQ6jIKZw1FbUH0JPhc+fMYuB4ecSLa0YKFeBdihw+BAJGUCQ2u3BPh4uml25m
	 ZZBv6ycqLylq7XFW6qs3jK3YJR0auVTdbEKfJkErtuHutyltIuwwB799zQomFBkSkRpGh
	 hyR1oLxS0aH7LEpv1cwSfON70dk2D2YQeRe28CeHRFBco2I4qmF4mth0Jo+tIO+UlLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
	b=S/DL9Qp6zrldniws1Y0aRiWguC5Rzf+rXqc7959/UXCeDl9K/8GXpXJQ08Coib+qorI5
	 +hxS3EEsHEtOF6gLvVF5VgVEReWzvPDrjhEMFEwlilXMx54yTbubC95Xmxk55RtQdhaPm
	 LMs0M5mCv5dd6Q3DvZxSb91bPwQCvgWbbVRFbmjmx66of8JNjC0xiM447tL/T2nZe1wsp
	 Sy9FZ9o9xH98Qlzh3+4G+1+hXLTdzR65qeZij83+ILOoZV6pTxl1dmyAGJeFJ4cRkl0tH
	 1AEKjAu02NDqsE9VXe8twRO9NUpoPQI2LpaWxL7QsjtdGxLAVC0ge6EWvUdVmJ5GVAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq7Z6lHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C60F606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C60F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq7Z6lHn
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f76bb5e893so26618845ad.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195351; cv=none;
        d=google.com; s=arc-20260327;
        b=YRkQa4BJo1qiJ5ihdFKn4BAlQMg1dtg0Tdna2a0VWR59Tc8NJiwgsMHMT8ylbZH3/d
         iJpw7+apBKRCJcqn7k7rdjo/YdsysDtuq2UL3BnoxLHIbAEroULXYCFR50pPXM1vyIu+
         agASKczgjCHIjOTJrP5d7Iwh4fbDhDxtKdxphr/lU81il8Rf1rA9eSvvXgDFAO2ermS+
         t5RVGt8Ld7wSwvFtcs7JaCZP6pMaRb7U+XB+V/TSQiEg5oyu8Uqx0kq2Lm3RglM/W0jc
         Qdo4tl3PDuiy1o7XicuoYAJC5gtz/CoatmKoPKNywzB8v3oFrhfAjNuoP1iAeCyuAL6V
         MRHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        fh=t6G47v2HNzmxVVI3tQKJ1s175UAZ38gRvX5payWQy4k=;
        b=hnHvsydbWj2IH0G7IjvqoFMDfSuLRBB818BIZF7TgA0mNIlbQnLIpO8XPFboOFlvSy
         HwiDTM8d5s4VVN+5OyCTuKaqOHLsvv4k9Cmouji0XYrPZwzxz34nd5Omr2o0jUjv5Y9x
         vI9rXvH5HjCZiVeWfJJ8J0FVAi00mrz7l/MH7/qv4b2NVjOJS8qPm1Jw9FhVO9KG6QcP
         VfCqrgbhWNUjHWFRLrSLdGf5R4P8epQMoHQCSHl0PMxhqclvKzBWmi6XII/G5fuQcw8N
         zRvtij2HLLFz2viGhknqrv3pGZYXribgBy5aV8PowSgsu5aWS9Y7jXFB/uFLoV3xnW6c
         RKpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195351; x=1798800151; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=Vq7Z6lHnvYuz64xijRdIMcxPicPSD/y7R/DWH7ZRZPkwLJYdYoIXfDc98NSFafjv10
         KypEr0dS9gfeMEypGSXt+CJaRJ+PmRKsdQWtU+GCJw//v5XQ2sLFXCb7nRAhBDTnLqPh
         Y3e80QxHxUGb1iR9WQn+xiIib62Nj+jUetWVYFu3+a3NMXRhSPHXgE2uvA46GuvuGxGD
         0+TA3AUcYQauEW88oifnKoyXcZC4+g9dj1gk8acq5sLhvfjI9tYcTMWw9sLy+chhyJ7m
         1P0RGkIInhSugIi9ek9IAKVxi3iEk9EVwL+uH4g79tf/eVPWrdf+i4GN9j8Q5y0OqVS1
         4x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195351; x=1798800151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=n3ZKBGIaRbDu/W6m7rlvTXwqel9S5l6EAj66lEWeSzsArR/9hOKYcF+h8oKrOi5LRG
         32iQtw4T0hAgPo/lakK8hLWAWA4J1awedCeuFkj4J+c6WOMamNdfQp8z0RxJ57kkaAwj
         4orVLeHHyjv2GkF8dV01VCNpciNPUbUTfSxt0ytH8Sl5cP86rl+eV9cEuAPRKLQ6W5ux
         ae4oh8jbntHBX3rwVKbhhAeUcSeckZWb8nNsErNL1haaSmKoNi/rnM4JS/E81PEYVW1T
         pvbQ0GxRM/wve4hG9aH4s3vbt+62z2sEEOX6WK8fvHt2wMm9oY/j+nGe68NWQUnKf1A0
         PAtw==
X-Forwarded-Encrypted: i=1; AL+hErGJG51rPXqfE79v/ELZV5pZLL5z6x2AOAc8m9q6qD1RtEJQRx70GczmK5nwKYCeVT0tnA/lDkpKxw63@vger.kernel.org
X-Gm-Message-State: AB4q+uFNMuFeG3tft0H1U2x+g5FL4nAJieIyrijV4UKelB/+tHhEmwjZ
	djoVCUgO9IHHPqs6Kaq2KBt5VkP7RNAuFnjs++6ZZ2+fH8aoyevWMNL4DdHiI8d5c1TQpL0/3un
	SbH2j7WatXoHZduAH13b5GftsstgLteo=
X-Gm-Gg: AZFdTZdM5eIMHkvPLKHAA4+vPIBza9u0de837sOY2eVmChHcPC+luV1aRJ6KK3/CJ7D
	jW7ieHcK7e054/hhr1LPpvY6LubSmXz3vYhCktYDDaKtkkN56OKIzrZU8zgflxXRQzUYwChdt7y
	QPQX4DtL0R7LGZP4+HrcCDi33D2KhHTeFth6VakBaYHRXxXl6WkCwIH5pi34YL7lXyDMBwcxU9n
	AFx/ZNYpoUkaZgWWpfOGr1PaGSAvUGbH+xdvZMyWjdnYDEnmKaZvWoYB2lglsH9gCQIUeBnD5oy
	aedfVliLX9VmehWSev/YZo8YgRgbB21exp/EvZ3JlBHHdh21HSBUlCYMYEtyooNXySv7TFZCu0F
	3ycY81dp9J5QmOBQjJB7GK080Iq2qKkO9acsmQaJn5A9guY48YjouwlHrekWYp+sAlR60T7wiSj
	z1Up1oPXzMs2LRoButg/ijcAg5wvCLvK5d4g==
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id
 d9443c01a7336-2f77236efa2mr96059565ad.43.1798195350832; Fri, 25 Dec 2026
 02:42:30 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
In-Reply-To: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 25 Dec 2026 10:42:03 +0000
X-Gm-Features: Aa3M54pJkzZnIFTCzFylSaz0MTqLRHDtLeX_s-GCGkJTIhgrBe9vg5fmhdi3-GY
Message-ID: <CAAxh=jvMzahSh-jYtq942aigQ-JCJwD5c2KFPoHo3UDew+Sj4w@mail.gmail.com>
Subject: Re: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: Kanta Imai <work@floating-gate.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, 
	regressions@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 5:36 AM Kanta Imai <work@floating-gate.com> wrote:
> Could e7876aaca263 be reverted in 7.3.y until the corresponding
> pinctrl fix can be backported?

Yes. The three patches of the series need to go together, but only
the DT one was picked for stable, so it is better to revert it.
6.18.y has the same problem (123a453356bc), please revert it there
too.

Thanks for the report and the bisection.
