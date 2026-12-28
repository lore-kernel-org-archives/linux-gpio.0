Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450394;
	b=OvwaL7aRPzHgP9xcmXtTgZKhYW7eiN+6K/z0AVh4/fRzi7j+KDO2mCysRyyKaWl8tpud
	 tSrNiQJiOwKUxbiG3xP5iVzmeMuv+bkzCoUk6NrCtgW/1yd+EZYGRJ3pt/+0jiBECuJfy
	 PiclKLNZ91/B/yB0XopM1DGIUWcP2qawGLId2NkhpFxTp4nn4J8laYKVe2pwgb1te3C15
	 ngWOUnHf9dJmRZLEjjOvBi8p4f30uTk21E5K/3PhpMnkUQg/BZoXOY1CKpr6EMp5Z+ANi
	 kYrT/ZycOuW/8ZK6i1qDPhGFhGfEf/VpccYpLnVhtawMp//ssMFzBhErHX1TSx6fuxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=Pobi3jJorbVwTyW568/QtgIIOPwtNVn+cLx9XRGHtKq1tdtSyldSPPC3YV/jF+A/xjna
	 T1KTqlFZVVgn9u+8/4B4tQtbLZEH7sz/8WcK3iTgfk6o2oPzikMVd3mNhqSOSYYX7N56P
	 YPgcBD7tU32vtXfXFMZUStUQXe0ItyTBppzrtS2vut6lPunaQfH74VUPArPjcws8nzhM8
	 eLJm+Hm8mJRE0wo0JBnYHwAEx6jZE4i2qbhzs+KZ0XRMuCV8ttO9XMptZJT8Vgg56TQZ8
	 0sK7gqiyA6JdFLM6QZLicu5Kq7Yfm5YZT1nQnY/t0KygPYrJRrtMRIdsQAUZW6X1qkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17942606A684
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17942606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681d866374cso4796324d50.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=RKjis3M8TulLm0jNE6HHIKmlkXTcz42hGOarr4Uq99TyshUFss96NELCbRGh5zeBHn
         /HUS7nKAIKCb+pBzsIp9D8yK0T7Bjk1FhWNhiDMQotEnC8wHGO+1WS2nT9fCTEuIuSp4
         Z9UZ6AFHTfc5prTS6iyY3Sv7R8e/pFqmSzOv9flxomHl1I43R5n8ceK2MjsUkto5HuTI
         Pb7IsOO+9v9KXpGjj/W6AKvkV56XSEXdTidd5OKz2DbMgDYsMJhC4pgRkFPnykOIwGgY
         eHhTAQUYdT/4rf1gwayDHW6LoQnzfy57d5kh5aRwYo2telibmQfViH7cgoJgxj7AL+C3
         2aow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=Y+vqLQHd1T6hoPek1amRj6zh3rMzZjPziwGOuh3glv0=;
        b=L9zgJEl+b09nwuRHxjf+a0McgOxT0Xe07O2KTWbxhuQ/GeHns5ciwLuNSQcwG+gIU0
         jNI2BT1pBoQS8z1EJQmbckWsHI9bYbRsWF04mqlGioQGT1mfvAHdrK3TDbS96TtfITjK
         pppxTnyBYiP2rpCo9vmpfVtqKTlQDufB2pYkDhewoOf0tWm3/nqA88r3lqfqgbokZWIg
         tZmZ0NfrC2vU77edwfgOkkewHI/dvHf+mCoYBVxkxjVeiyjIsxCp5vd6scTkxLsElOly
         mQNR48W96rkmlhV9rXtxOLofgcgyetPpgDAKIdzX/qswDeqk4/EoJog/GcrVinkjbxPQ
         YuCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=fjO4U7xkC2x29GFfdQCq/vsIwG+tNzEidXrp45Cr0lsZR39QhJXzbhxgVboxo0coPd
         gUtP3vLh+UXQ57IsUVNzoSz4vJU5dyeWLPyhuCAf8YLTjZ9HrGwE+ihdSxRxU15NzFnw
         /IqfC7uW4hPDE2r4EHJNR3nU+MOU+QOBDKmmvujsbeGlROoPzd56+E+tRdKPWDzeBw/s
         yUoEpOzFFpgZaR/vre+K36mXrSADp2z4SP8ohK/fIP47q836og0Su3GVSfBNBisu3fe3
         cyr2aJ0QmtX6u7nQm3tsp6hLkOCq32je7dzlQJyJPtEZixcUaLfzXJlWRMrWGQhf7gRG
         Efrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=LSJiGwgMhstshAs0r6kQm78ho2dbcWcxOo5lxMONifZFbUNQ9tohnRW6TXqTOm+JGz
         kwrmp6Krs+dT1zOwrqwl4CXi9xd6Dl144wGkFPZwBnR6sTHhbVY+ZejmN32fSGP2VlmW
         bYVTuTB5Owh2MslFR9rrQMPhG3wd1HIDqxdiroVZKkWRwxERXKa5q7AtMQT1qVPSQWoy
         IV2f/6xf6SBy6ptQrhHT5AF8MGICQSsOTVL6SfMj/Ia5/vcoK3BF8gAAOvd10+c6Rlve
         grt4lmc9ePPUholAY9Nl95SseGcA5N6ViK8bPCHqrpg2ftKeT6ejQ1cDxlmxEhpqDNfb
         1S+Q==
X-Forwarded-Encrypted: i=1; AL+hErECyk8lIQj9wcQ+ectvlnQRoBYYKlv3ukianZqARv7f1YZWJIA3MJkbFcVPQ6Ies6Olml/Tc0xQP52/@vger.kernel.org
X-Gm-Message-State: AB4q+uHtd+1Kn3qCy3cXsD7IVK0qA5Oy/dhNFC+LJh4eHEvqRPy1L6h2
	shU+OpnYfBUaQj9aGPbdom3H9u99ev4jc+zSJnOBJBcj2TMz82xaUamp6ysh/PNcWyFxK0waF9W
	G/OKQCVFFVEES7+roUdwxwULzMsfhJ2Y=
X-Gm-Gg: AZFdTZfIEB3LB/OTo3ahg1QnVjkKnywacBb4Kc5aVjoA8ZNjyBV50/8rKtSPn13goKR
	uUha/sS+d7Po/w3s8bHMP5/ytHYR2pLvtjz8q2zntCOQqTL+1nrF9OJCleUK2WjngEuNf6ng4JJ
	beOxgg/LchcW14f2kUGYNExEMJ1nKhGfA2xyCiBYpUFeEA8oMvRmqieX0NE3iPEdutv1r9jJptb
	d2R6kLXUVgKfFP32pieWex+A1xInX84M5A5cVkfdG6TIYwdQvBS9NVdZbP9A+hiyFwaRSk8YSz4
	EVU/4tvndi1YOeH0Vgr8an2fEul5pG3gOneqOJ4SWmIenQkiYEO9t7FZ6gBsTgeXr/me82/62Ir
	icBkSaRYcrwTM0Q0GS7hBcrIajmv2KX/kuf7A9L/03n95nevH+vqNcxuFr+SjBznkw7VzIj2/p7
	iK3qgtUL+W/fudNCz4X1fwmZkovFn0SOh6AQYGHWc3lYe0q6AvImhM6vYFbZA4z1oaeubvxRc1c
	PNiIphjQNLtc5hmstVgqNPXUjD47dgLiHZCg6tQyHj8FuPnDp+kPuCbSy3RzA==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
