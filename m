Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501912;
	b=YBTXqjq3/HunG0ryg6wxMxhE1rrvxZe2k9EO5nOPJ5rarPUg/cK3pUxog4JMSlN9qF37
	 xauiyXOV2udRKU7AeeuYTjzRpKZt2U0Mhi7ZCi0q+Y1LDCbl2DgFYy/yqFGbHkZO1YeVJ
	 /DRqRFDqzw9mfoIjhx1vAzjXP9CZSL6MAWGfteaSgPJME0pnwTirTLcMjcsV6KXL/dQsC
	 Hwkr4b3DR+XbUyOSnmANkUXqlu37ROnIe6VAeJRQRF0LnCncgffCMxtkuZJIRlYLTzHLA
	 KvJtOQ2N9hnWboIwgeNRfydq5iewg6ovPg2hRzsjE4qG9wRCQOlE4M5SSjsHgwU9Xqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
	b=FASAKthsuTOHHZGGKnahg1LBL6u1R5/ng3NsiPnlB5ysoJfE4KXOi0Mqjtny6N/BaVr7
	 PIyCus8PLYztpCrAwWW/2kJFBv39jO7XUbDUVw3Nw1uCu+VtD3CPKwrgVA3ZDho9+1aux
	 tQRSZp1KABCeDlRNigyyqUyDgF0aj/eJctF1xXRLQpwxK4S/r8s+HVADCFzKUwPm6LuYv
	 Z1KGnifQ8XbFu2w8NAdnkJqjmTZInVCoDM8TfyqixWurjnqwDmvhJMkhd+mtF5V5zpX+f
	 GHyZ246Cz13CJ2b/cnhO/yGeyLozsPX4Xfdt6O5jDCVbcDemMJ8s6YVAlFftY8NenCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCzLEUji;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C06606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCzLEUji
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1834222f8f.3
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 15:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798501910; x=1799106710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
        b=sCzLEUjiey41kJCtkCx0FPGT8uWgrVtjh4iBCTKHk+lMUnj4t+1AZeStX2Y3JmIXui
         VPQek2goqgWXvrQko4jM0iVwbWMvNHKJvNQDBFMqz6/eQFqrybshzBS9qskdNvggXuSP
         NRcJFzWvTmFnZ4b4N0DeqHQzMWM9pkb+iREPxIE96zyOK7qWiveRcf1fquSISna33jBY
         VwoRm5BHPMOoqCAD0l70uECjfTcrxekOs0avmXzsDJg3BC30VzgN7R00bfHydgjBlgTn
         1OxP7Xk68aFz0KXHV9ak3ApYLWraNd0Boyi6Z+8YTduOCKyR6WyRR8tCQiThvN+KMEvb
         d6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501910; x=1799106710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
        b=fDpInRfK6pCEVgM1Hirru5SpDypvf8tDLlphkrNiBdyWy7YrPntdow7Uwu1EyhlL3z
         +hv/YlqCRKR9G0kL3h1ZJO49G1Vv0jzgQCLz5DLVvnyUQkJhEAt3wmfw8zfdCVPupNRQ
         U+lAHdYOmE42O1MQ9M8mNuXnLh8nWb8tpKeqG2pT8YT9SJcVsokqaOMoyq2F7Jy4VYhe
         noM/cf5pMmL9IkgJKJc59b5G8UhWSxytfBDIsF9B5cWDIdzzNefMsP6PO8dk1sc1+uPG
         rGrAGUgMgCkPlyYp22odRXxNcMyGVaWNPoSJgGQjg6JJm4j3NmXHxA+kLmAQE+mRrY5M
         rmbA==
X-Forwarded-Encrypted: i=1; AL+hErFc9rag2SapmBxNuyYt9crBenaFeibIBfB9/UBKR5gqeVfKMk2S0C7SzKs8vF1kU/URzOUnW7g656TB@vger.kernel.org
X-Gm-Message-State: AB4q+uEIcxBUByPii0cZEMiQADBa9A1X0/YdnIjYSVSrtFQCdfQMVd6K
	OBXh+FLZKBt4w1VaVa4SAuaRUh+j9Fpfm/DEq2unvG5biMKjkKgodGiA
X-Gm-Gg: AZFdTZf732lDei4EHuZAbOgJclhIZufh8qP9yRnKoZ/Vfx6W5IZnRTMJvu78wEM0YVx
	1MOEjtE5NU2HoNzzcZJj8ufuJonTm43loXhnD5Qlq+cyU9UOxKwp4iLA1LWOMD7RP+sKHoROsNu
	jmwhj0fernHuRo64bZQ5AeSwKjKItLq76qz1lIiDEG0YYuTRa0CWfh8ds5oNBM+zONSe6wChtB8
	vwUBqaPr+ZOWYjrG8rbHDnskrQAfDXbuO/pewAXq8ExI5dkdjWCtl6U7u73A4cVhO79fFvG6uei
	RsNQ/n8Tlzg3EOgwQqLd3owQsm04mnY29UA4JtBmc3mCIwBwwEwnH12ypyzdejJjuaba/gZDbOv
	XR33Ps5YMODl7Wa1El0u0D5AZZuWddpjtFHjkodPsnQa816x3Qc3pP1XtOmla35jny6e6VeuuUL
	8BIwEZ2aFtK7UDauw+YOhIuBqrAnRm6s0sIZs7N0IeFczaF045G00whsW4LIg0kqDt83d+IXzqL
	nyIFVJmEkFwgo1oEdEGsR/qS4AebVNJM5esIMmZB4aCt+1XhUobgBFFF76iZFMOtLLOiDQdphYi
	YdqLyommTkTjyPoVgbHBRaFZmZGBVspA5A2yan8E4+ZZvl8TEeCOq9QElhjWoXvC+j6QGKgu7f3
	WAqICRuUrWC6E/FwRGzMpKFuW5tyzMY44UkrVR3ttomjsNUYIoxnrg+Kfj7tTXw==
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr21027699f8f.41.1798501910277;
        Mon, 28 Dec 2026 15:51:50 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm54977113f8f.24.2026.12.28.15.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:51:49 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend
Date: Tue, 29 Dec 2026 00:51:46 +0100
Message-ID: <20261228235146.7890-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-290997@kernel.org>
References: <sashiko-outbox-290997@kernel.org>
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

On Mon, Dec 28, 2026 at 11:47:23PM +0000, sashiko-bot@kernel.org wrote:
> In the next iteration, amd_gpio_set_debounce() does a live readl()/writel()
> read-modify-write on the second pin without waiting for MaskStsLength to
> settle, so it reads INTERRUPT_ENABLE as 0 and writes 0 back.  That leaves
> the pin's interrupt disabled over suspend and breaks wakeup delivery.

The code before this patch does the same back-to-back read-modify-write and
also drops the lock between pins, so this is not new. This patch only fixes
the wrong value in saved_regs[].

I don't see the broken wakeup on my machine. Traces of the unpatched
v7.3.10 code, with GPIO #4 as a wake source:

  after clearing debounce of #4:  #4 reads 0x57400
  on entry to S3:                 #4 reads 0x57c00

INTERRUPT_ENABLE is set again before S3, and #4 does wake the system. I
don't know what sets it, so other machines may behave differently. I have
only tested v2 with ignore_wake set for #2 and #4, so not with #4 as a wake
source.

I can add a wait for the bit to read back as 1, like in
amd_gpio_irq_set_type(), if the maintainers want it in this patch.

I used an AI assistant (Claude) to check this and to help write the reply.

Lenart
