Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491776;
	b=QQ2LtMK4fyLCjqn/li0e075qt+3Ukk284UjIE9SYqLq7w2i3YbS6RxNM0JVf3PH8gyrp
	 5+UiD6zGnAKGGZ+KZVAmBYPvW5HStB4OD5c9zY1cP/HyI1Z3vmROUrhk2gBjJI0E/pRFH
	 D7QQLkm2+HZiaWmKQlPjymWgAtN+uZU2b7Jvly0dtAIe/pK4COZUgZN9mrAtI52+lqW65
	 POTem1DPrRW5FhjRnNrAiEb/tgY3rEBvHqyIr46WZ8t8tldqLgICmJST7XtmZQjqZbDgq
	 zy8F45NFsRm74Y1KIeMcjW+KFAcx4ZAN7XyTDUo8/bxlusChADeD/6W7j+MTd692WVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
	b=GRTWpu23ym17zTpp4MhcdKvm4XFLsFyjB7bKd6qnIw0/PljcQJ6iYS8hyrIheEC8IkIL
	 gG2/Y62WxaXAB0LPwWRlpN203Uvx+js8eAydF/B2tbkTKE16ZLZz80iIQ3BxEy1yD5dtt
	 eGMJd7BTLTIiX7Zo+CNS+V5lNyHr5uFTtzuQz8d1pfoKmidSSqAA+nfCkyzXosZlJamTp
	 9rIZW45kbi9/6LSGIbMs6JaBrM+Leesi5o6rYxzaQUagbihW8q6UZ3em/SgCJnBz3R0Ua
	 CPdhH8pJDkZojUbsAuD535nZTC4WE7PoCfxXEw7E7GKeUpPt+8n7ADjHV+YZ9PNYONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lD+MfN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E67606A329
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 07:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lD+MfN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so4252845e9.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=Q5lD+MfNZoI4oMsrGsWcECP7Hr27+qXvBg/pgNTpBTueDQ8VZaSQPMxJoGOfL+Fjo6
         ors6ZxjFGqwz4vE8B6zM3hiw2l+NlpyFHSAL1YJFIN1CxNJkvJwt6eZUCRlvNaphM8lX
         VcyYlewgKbJCVNUK4IRGr7KesY3OQ1tckGenhdTtVggCTzvbvcwO+66Y+VVry1UyMybV
         Y/N/sh6tLmH51Zd9RM1SkZDiC3QMtHp0CJPgi0xOMOqM5QdFPg5u4XqDI2xOfzI/Z30r
         W/pzmxv3L8bpKHINsh0nLxHfLISB3cRI2gTzf0EFfQd9XUkaPqFHoMyaRbioDRQDQ2f0
         PNtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=Ev1v1vrwI8TWN051YDsPEbYfezfNsOB8GvNmD7EfGfhjDeizR6qG/LETigoLJ1PrrP
         ZEQN/8HwKisshT0Cu6AQJ469pzHuwIqNwZaP/StaWLN/5ZiQZok6zknX4zWr5hFDlzNJ
         fSTSbuCqkzwzYaFi++jpfp9DQwF05eFKVLZRfpIV1uUxoUgFwHwehiQ67/JdjKVzbC+7
         h7NqOwWXh/AtT6aGLYP9TUVsbfv/X60TMFs6mtDN5/RlxJXVoV9G0veZ1m4FzO4vpoq8
         iKEd2PMRk0A28rFIh3rpTSndoOr1+LqwzyvlTc1mhI62ugVq/oH0vm5FVkrJxYv/rQLq
         uPkg==
X-Forwarded-Encrypted: i=1; AL+hErHachMnjscpM0xM4VBwGasIA7fzKxcLU2EwzX5Kkk1vqfoTMBrhFBOyagPlm5O8qiG4vjoB183SWFE6@vger.kernel.org
X-Gm-Message-State: AB4q+uE+vqJmf6l/cCdNt25eQgPywEtFYQPnq1vQsUxN+v/YUnQ3fXzD
	7nFiyF/pL6r2mZgE6kJi0jISCmye/U3K3Bh4MngKxOyIkYPJ0Q8PQobZ
X-Gm-Gg: AZFdTZdMrORqkmfP9quXVE6O+lje2lOWtgaB9xVRtXtG66UtWdia/7uFDM7jMNB8jAt
	LOgiJgO+N2xAGxlUqDAZs1cVR2z03lsl5sKGNnV5PlqDdX0nrn6VrpDeHwAyUPqciS6Imul9p7z
	eIOc+QF54stsS+ziiL9o7nq+PhUhjaYCrM1ysnFK6Mg7oXTo899I57/OxH7zmmF8qTM5RsCYyUd
	gjZVpBfJX7/OysyL57Ti8sKxenVyQllETQYgImfO4DJxsnjNUpgNuTR9JJvJb7jbLi2amrrpxiV
	cm5YqK2SI0OuVlnyXC+sHaIM0Wuqc6FQoBUyX7hqrxqyd67jMEHhP0pwQkdWLpD75kQ3zbgvS7V
	yALYXDTZZ6EBhIbYOr8g/eSTUF3sVsVz+85+FZCLMop2PAZCqxNijTlW1KS3l2g+yj+QWsLeXKQ
	AXmvZPWFuc03uSe+/UJ2qIogAwUy4lLbqm1DK917owuChyxD4zTyGCvgtlxFKCxSYprkgSWQ4kQ
	w+y4eVTwyp5GI46M+EWAKLkn7msHeM9VNpRQ5cWLx3czZvILtDnTkeG2LDlUkzvezlohPCS1Ot6
	EdMYQWUvhLCSxo54gfcIomA6Fe3iiRNcEjCZkwvG+/Fn6AL9YVHFkhrbWEQ8ojU=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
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

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang
