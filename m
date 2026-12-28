Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450881;
	b=Dt2Y5hPy5i3HoVKanrcP2h2LbVOjl/nRzbnjg5P2yZkG0ZEjrTm9L3X9jeR2DpjTeEme
	 rK+wSRjnchrcDu8dNWu8q7tf/fKIJzmZZVF2zP0j+mr6jJvE6ysIk3BiYbg8kw1UaI23m
	 dxvH88VpE2R0zQRjGq6+cTK+E1SZsRoYSg6FldN6CuBxQhePNGfMIqmo3dLJVo9LDa7su
	 8WhIHMYdmMWsWfjg7QdHpwN1uy3VKl+qbfTapgFTGCenTdAg/7c2VFpa3i/qg106SBlMB
	 xAQbGkllpWRJMfFszjXpeRji615U1vCF0Fgw+k5MXupLeQQ/PQv1/zNz8emtbeMaxww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
	b=M6WhVcLXUrnw1K+BtKE0AAPUYyeh4Wi8KCR0RHPKHFMWbIlMkTo58x08GcAxfcXpjP86
	 VdVxyB03Zo6Nc3zwzudXfnzI4c+T4iplQbkN1XCKxl6fEvhaqh7dyVhf7oQU4KKJylWwT
	 0So8+FrdbLVXWnMWAm0Zv/vmwDqhuEcnSqK4Oscg6r3tMwCsr1lSExBJ6S+sakrM88KIq
	 BKHXKg5y0E2MXoBBHCaYB2VcGKK2mhnhAG9ojtL55fHqjalsloFTI3eH4RHTfItlgjrr6
	 MSDkZrAjaK1itGgWM5pqo640CuHkzgE4zpnwsh+9ZKR83u4h8uhLde7X8ue+I2f830A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F75606A69D
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F75606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b921bd4c31so39970137b3.2
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 01:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450880; cv=none;
        d=google.com; s=arc-20260327;
        b=Tm74p8i+hPvhD4wck+Pwzh3GdSWjwfDcRgOMJfIIAPh/K4I3dfdOmAM8gUWWRuwCts
         ovZ66UljsEWzfjkTIFAKU7S6Lh3aXvPajBz5vtlNjgoDbjOj2USHxgDcO7L2wg4whgSP
         PpK8LyZaJV/kZqm1rCR0VhEP5hZL8RlQPsM+TkI6y7F8KOxuoB5GPk18NWoM8L3Kq15t
         HD8tzZ5qOIRqC/q5wGwFx7oq6pIXDeaL0kAjm+zLBUOkpZntpUCn2UD7sJip9dmLPTDn
         UvioxNhc/1q+waR7PajMTtxgcDPRROzFOy+JSEZCHisAuxhYWknSUcI4cU6znXuJCMZh
         X01w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        fh=39A+KtMBUmTsTa/tBGInQ0radKe/o9sBDpatCEr+rN4=;
        b=auRhQokdnaH5ocJNKXH6kc8Wm897159YOr1G652nKywG7KopBTdmtp0qco3rHBsMrk
         ELqyH1LbYdPGQEWsaymS/bKB2EInuTFVtpeSZxL0FKEy8CoqEtSC0U4SVyIvSM9r8A6c
         sKh0pHNnHkHdqaMPvmkxNiqOn2MJd5ZlgWsl7eZXjSQsEeiSympubdUY1YZgZUq/ath4
         Ux1c0uBRTh6v9vYwAh5VJwXjoeO109lvn/Vqb0MDq9U5wTwyuttHgk3MeivK1WPtCAfw
         T8nglNNHCeUjCVkXel6LiL82zdJ4jmAd2/2x30U+48OKmAhEfZcoq7R1PD+IbrC+buF4
         0OGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450880; x=1799055680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=LHxqNFCp9JcgCcpXwb31bsPjiOQt+B4KiREq09Lz3ggloz1OVTqWeevZ8tlBUYBZVm
         gcg9OFgmzfKs74sJXHKW3Rf238VlFLHljZ8VkskaeFWM9s+GyWiz08cK6I3uBsXJaLmm
         aQ7TLbTS5/nm7MaMfM2L5N8v7MDyX3cnBj2iO455ViLaZ9OOA/6v0OhsgERFHWBJgXv7
         1jtFrY289BY3LQUox4s1YKBYvU2JxjB86oYQnbBKvOx+Mcj7iK5zpR3IvaxVucrE1XNC
         SXvZko9hmXdwY2JqjIw6Lx08bL74hTVeSDSZ6QQUzfaxXz7eogRUPYhxFgbi09wdy/VJ
         iBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450880; x=1799055680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=C1O7IXQS+2eqmoX+PgsPiOs90LR/DpHazTH86ctuvlErkpVhTU3YxvuBCwnyEfY9jZ
         FbP5ZdHba6X/i7Sm7rUjRWanF0/uT59QSbdYDgAg5FaSgK3PSCLqB1ifNHJCInPOnCO1
         WHz0R1WvxSqyry4Uedc7gnncbWV8e2fAmhLo8lj/HyxqyABHcZ8QfTi7fzqe0q/FnExI
         cMpOMTLBiWSDYCd3fjW6VA31T/IBOyv0Iqf2NyybcSGIYXD/ZmIKRqAVtcr9x1UEelOQ
         lklFwzJPMJX2vOONZ/fVDPn65hJ4MPVjd0lrbTRj/H2qEHV9p10RhPRyoPeaJqV1dBSC
         E6CQ==
X-Forwarded-Encrypted: i=1; AL+hErHQfP8G41Hs7MRuRO+tYODEFrTOGwzpCTlgTwBqwoq69As3uuUsOMm5sUF5Gr1VBkdqSwW0GVnm6sbE@vger.kernel.org
X-Gm-Message-State: AB4q+uHm/mqlPnBWF37fo80jRiBFixVSQmqfaCyPBnGy4vUS814FRSs/
	AypPtD4c2hgOxyKgNhwDXwf9pR7tb88oioDqKU79MUOF3ECr8oTo9WvlJfwSvuWOA0UttD3hC3Z
	sgifx6GwBod1uAdN5+JrLNC4mv8LGIhA=
X-Gm-Gg: AZFdTZfw3gFZtuZ7CJxvGVWp8nX23fxdpXQE/9v9XBArmZDiXq5bAVeDYYYOI9ymAVl
	i6hyM1Zxrz8shN/8WWi/oRyKisGx0j1Zaqf8kKrQaC20zepZ3KVcX7LQJWGEO+EiZ2z+qV74iFk
	bHNIZYEKw4uP2xkGSLuOVYxh2SgpPIV7c4V7GxXFefg4FonXAPoLsVRmFObLe/3fLDYFvBY5NA9
	R+hYcSdS5PGJfmX4hG/f6XmHd2dXdh9ucI4ggqyc/SCmSG07B1WsbNSJaEfCGabpU4DsMpNvokw
	oPjMJ3L5HizVTRNkdT9BaLzESSfHwKuUWiDjE+p0m/xxhTqaLqC4uQpZMKguHPqYFTKqhDLk0Bw
	I0ehYFdfIBLKz2LDmXBKKcwxeMdY2LzDBndT0vBANpyuo2WlqupNS2lQwTSeVttgj7yOo7hZpVs
	fKJSS+HI9xSBuCwv2pQ1VeWd9TcrtVM2ZcKBvCwMd7od/sy+7A+N/jzAJhx/Jh+QiZ1yVHK706J
	nNZ7I+5lHx13rnztSriu/u8KmM0dXaZLi9TTC3ynMHNEb2QeEZuboV1+1yvAw==
X-Received: by 2002:a05:690e:1201:b0:682:5676:52be with SMTP id
 956f58d0204a3-68256766245mr1598495d50.0.1798450879684; Mon, 28 Dec 2026
 01:41:19 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:41:08 +0100
X-Gm-Features: Aa3M54oP9eXWkfPrjM6pDlfEqyWbMYdC6mL6Y56Lc8VXCAy8v5idQqP1l4_ipb0
Message-ID: <CAOiHx=nqp=z7capdjDJD38A5ZpA+XfOP6+0E+NpY2eFW2A4Kgg@mail.gmail.com>
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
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
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Paul Burton <paulburton@kernel.org>, 
	Kevin Cernekee <cernekee@gmail.com>, stable+noautosel@kernel.org, 
	Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Justin Chen <justin.chen@broadcom.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	James Hogan <jhogan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, nice work!

On Thu, Dec 24, 2026 at 7:45=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> Hello all,
>
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
>
> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
>
>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
>
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).
>
>    # Raw spinlocks
>    mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
>    MIPS: module: make dbe_lock a raw spinlock                           *
>    MIPS: sysrq: make show_lock a raw spinlock                           *
>    MIPS: perf: convert pmuint_rwlock to a raw spinlock
>    MIPS: BMIPS: make ipi_lock a raw spinlock
>    MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>    MIPS: lantiq: irq: fix irq_set_handler API misuse
>    MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>    MIPS: lantiq: irq: fix trigger type handling of external interrupts
>    MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
>    MIPS: Alchemy: make the BCSR locks raw spinlocks
>    irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
>    pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
>
>    # Atomic context fixes
>    MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
>    MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
>    MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
>    MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
>    MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
>    MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
>    MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
>
>    # IRQ threading fixes
>    MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREA=
D
>    MIPS: SNI: fix the ISA cascade interrupts with forced threading
>    MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>    MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>    MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREA=
D
>    MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
>    irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
>
>    # KVM
>    MIPS: KVM: free GPA page tables with free_page()
>    MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>    MIPS: KVM: handle pending work before entering the guest
>    MIPS: KVM: allocate the wired guest TLB array at vCPU creation
>
>    # Config
>    MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
>    MIPS: Allow to enable PREEMPT_RT                                     *
>
> Note about the first patch: it comes from Vladimir Kondratiev's
> series [0]. It is here to make sure the series is standalone and we can
> discuss patches needed for PREEMPT_RT easily, as this one is key.
>
> My testing was done with more patches than that:
>  - some fixes on gpio-nomadik [1], the platform's GPIO controller.
>  - MIPS hotplug fixes, to be sent soon.
>  - MACB patches to improve IRQ management, to be sent soon.
>
> [0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688=
f@mobileye.com/
> [1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369=
c3@bootlin.com/
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

I have one fix for PREEMPT=3Dy I did while testing BMIPS, which I didn't
submit because I never got it fully working:
https://github.com/KanjiMonster/linux/commit/98098aabd43a3a05e192de4908ceb8=
ebd6505389
("MIPS: r4kcache: use raw_current_cpu_data instead of
current_cpu_data").

Disclamer: I didn't check if this is the correct fix, just that it
makes the errors go away from the kernel output.

I'll give the series a test later to check if BMIPS now works stable
with PREEMPT (it used to start to log "scheduling while atomic"
warnings, then eventually bug out and reset after a few minutes).

Best regards,
Jonas
