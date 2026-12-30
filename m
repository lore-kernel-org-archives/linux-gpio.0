Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616270;
	b=0UKoZGV8ZuaJTOj4JDE0MiuRhvuJX6JnsK9RCuaBc8FEvZ3JWl4pX1tHujLaP0dVuyRZ
	 nOJxueLM4GTeehMe7Y5pip5Cgf5iL6eww1OfMNnb6lVC4S8D3t+bWfHvxucyrST0l03rM
	 NPGsk7aoK3OmptrA/c7ELN5khNxeKBfYLK7ZyUph72VpM4E+MxaRb2XJOfrEIU8+nmuhv
	 6kj85ShFl/sZiTPS3qTQI3bQ+vTOfCPAE/1gx0zTBdoSPXpSzlgY6bluxxReLTtBDrkax
	 V13tzjx5I8y/7qPVYuiKycb8xqFg5mbnzKaHBCwLr8hXqeN1YI6tLgVJ9LJqCfOofCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rCds8MDWE6HF/GPFzGmDROmWXd/qd6TMtmvEKcvSkb8=;
	b=penYO7m/SgjwU7hFcvSwKhga/uvWjUY4OUi599KIP0fxgw1v5LfRMvSwgimO0o0q0cZb
	 hv2dk9TWufMORWZjvNTM4rece6C4O+SHruiheaixuN8GIsjtGitjTnRTVZJSoxgY5ElfY
	 n/Om9Opz9xn6GMu6ZLPXFYAOzV17yON1/ku6IdAasHXtHvxZqXr3VRc/v9+p9Q2vDTdVM
	 JD8p9vP7LMtj+/TzT7bMP8jrgI/sTiExXpy57n+7cmFH6qfROKwEBj6qGRKEUzc6Edvtk
	 3cyPtMU1eXeIancENUxZyckn/5OXFlwtXb4VqGRS4CZRl+Fk1GlbknMF5HFni4zdROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+8NXep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAE1606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 07:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+8NXep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB231F000DA;
	Wed, 30 Dec 2026 07:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616270;
	bh=rCds8MDWE6HF/GPFzGmDROmWXd/qd6TMtmvEKcvSkb8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c5+8NXepOjkQp3UdMUcgpmMRpNEaE11YdGErBTc/1amCYOwNeyVSVWsfEpujRdqdF
	 YeD5U3ieghof8fXPxYdWJICjkvucd7dl5ytIQ2KvxCA0JK/bUWS/efFKWjFNs8CpxO
	 FMCezd9D0mJYd6fkKdJ4SVNFAWA4RCXrdWnBg8mmx+zyeLgUf3oDUv+oo7ITJMkmno
	 bPNcCV5fsxcZXwF8cXmEZ88QvG+7h8qbhjhQ4uRrm3fHiykmt1fhxPKmOlwJUW4ple
	 abxJ8TgWqd19/BbpvImsbmbLDXEH9uZaIfc4L4+ySSToa5MJYSYbp8KE75ahT1IbPi
	 VuyeQyBZlIZKQ==
Message-ID: <sashiko-outbox-292435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] gpio: amdptpci: add support for AMD PT PCI
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Szuying Chen" <Chloe_Chen@asmedia.com.tw>, linux-gpio@vger.kernel.org
In-Reply-To: <20261230071528.6015-1-Chloe_Chen@asmedia.com.tw>
References: <20261230071528.6015-1-Chloe_Chen@asmedia.com.tw>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 07:37:48 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] gpio: amdptpci: pt27_irq_lock() sleeps in irq_bus_lock on
  IRQF_NO_THREAD chip
- [High] gpio: amdptpci: unbounded hardirq loop in pt27_gpio_isr() locks
  up CPU
- [Medium] gpio: amdptpci: devm_device_init_wakeup() clobbers PCI wakeup
  capability
- [Medium] gpio: amdptpci: pt27_gpio_suspend__noirq() clears WAKE_STAT,
  losing wakeups
- [Medium] gpio: amdptpci: duplicate wake IRQ dispatch in
  pt27_gpio_resume()
- [Medium] gpio: amdptpci: pt27_irq_set_wake() lacks runtime PM ref,
  dropping wakeups
- [Medium] gpio: amdptpci: pm_runtime_status_suspended() check allows
  MMIO in D3
- [Low] gpio: amdptpci: pt27_irq_set_type() updates live WAKE regs and
  contradicts docs
- [Low] gpio: amdptpci: direct include of linux/pm_wakeup.h violates
  header guard
- [Low] gpio: amdptpci: Kconfig entry omits required PCI_MSI dependency
- [Low] gpio: amdptpci: probe registers gpiochip before parent IRQ and
  INT_EN
- [Low] gpio: amdptpci: redundant PCIe MMIO reads under lock in
  pt27_gpio_isr()
- [Low] gpio: amdptpci: unwrapped gc->get() races with runtime suspend
  in debugfs
--

commit 640e2cdf233a71c49b966a6db4677bbdea28814c
Author: Szuying Chen <Chloe_Chen@asmedia.com.tw>

gpio: amdptpci: add support for AMD PT PCI controller

This patch adds the gpio-amdptpci driver for the AMD Promontory PCI GPIO
controller, using gpio-generic for the 24 GPIO lines and implementing an
irq_chip with wakeup and runtime PM support.

> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 55e4280029d86..0523b707f4e78 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -1890,6 +1890,14 @@ config GPIO_TC9563
>  menu "PCI GPIO expanders"
>  	depends on PCI
> =20
> +config GPIO_AMDPTPCI
> +	tristate "AMD Promontory PCI GPIO support"
> +	depends on X86
> +	select GPIO_GENERIC
> +	select GPIOLIB_IRQCHIP
> +	help
> +	  Driver for Promontory IOHub PCI GPIO functionality.

[Severity: Low]
Should this also depend on PCI_MSI?  pt27_gpio_probe() calls
pci_alloc_irq_vectors() with PCI_IRQ_MSI | PCI_IRQ_MSIX and no INTx
fallback, which always returns -ENOSPC when CONFIG_PCI_MSI is disabled.

> diff --git a/drivers/gpio/gpio-amdptpci.c b/drivers/gpio/gpio-amdptpci.c
> new file mode 100644
> index 0000000000000..d79bd84f4154b
> --- /dev/null
> +++ b/drivers/gpio/gpio-amdptpci.c
> @@ -0,0 +1,751 @@

[ ... ]

> +#include <linux/pci.h>
> +#include <linux/pm.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/pm_wakeup.h>

[Severity: Low]
Should this include <linux/device.h> instead of <linux/pm_wakeup.h>?
include/linux/pm_wakeup.h has an #error directive against direct inclusion
without _DEVICE_H_, and this currently compiles only because <linux/pci.h>
pulls in <linux/device.h> transitively.

[ ... ]

> +static void pt27_irq_lock(struct irq_data *d)
> +{
> +	struct gpio_chip *gc   =3D irq_data_get_irq_chip_data(d);
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	int   ret;
> +
> +	ret =3D pm_runtime_resume_and_get(chip->dev);
> +	if (ret < 0) {
> +		dev_err(gc->parent, "irq_bus_lock: resume failed: %d\n", ret);
> +		pm_runtime_get_noresume(chip->dev);
> +	}
> +}

[Severity: High]
Can pt27_irq_lock() sleep or violate raw-lock nesting in hardirq context?

pt27_gpio_probe() requests chip->irq with IRQF_NO_THREAD and leaves
girq->threaded false, so child GPIO IRQ handlers run in hardirq context even
on PREEMPT_RT.  If a child handler calls disable_irq_nosync(), genirq invok=
es
chip_bus_lock() -> pt27_irq_lock() -> pm_runtime_resume_and_get().

__pm_runtime_resume() unconditionally acquires spinlock_t dev->power.lock,
triggering a CONFIG_PROVE_RAW_LOCK_NESTING violation on non-RT kernels and
sleeping in hardirq context on PREEMPT_RT, and hits might_sleep_if() if the
device is not RPM_ACTIVE.

[ ... ]

> +static void pt27_irq_mask(struct irq_data *d)
> +{
> +	struct gpio_chip *gc   =3D irq_data_get_irq_chip_data(d);
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	irq_hw_number_t   hwirq =3D irqd_to_hwirq(d);
> +
> +	guard(gpio_generic_lock_irqsave)(&chip->gen);
> +
> +	chip->saved.int_mask |=3D BIT(hwirq);
> +	if (!pm_runtime_status_suspended(chip->dev))
> +		iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
> +
> +	gpiochip_disable_irq(gc, hwirq);
> +}

[Severity: Medium]
Can the !pm_runtime_status_suspended() check here (and in pt27_irq_unmask(),
pt27_irq_ack(), pt27_irq_set_type(), and pt27_irq_set_wake()) still issue
BAR0 MMIO while the PCI device is in D3?

When the controller is active at system suspend, pci_pm_suspend_noirq() runs
pt27_gpio_suspend__noirq() and puts the PCI device into D3 while
dev->power.runtime_status remains RPM_ACTIVE.  If a consumer ordered after
this controller on suspend_noirq (or before it on resume_noirq) calls
irq_set_irq_wake() or masks an IRQ, rpm_resume() returns 1 without resuming
and !pm_runtime_status_suspended() is true, causing BAR0 MMIO in D3 (PCIe
Unsupported Request errors, dropped writes, or 0xFFFF read-modify-write
corruption of WAKE_* registers).  The same happens during RPM_SUSPENDING and
RPM_RESUMING transitions.

Tracking hardware suspension with a driver-private flag protected by
chip->gen.lock across both system noirq and runtime PM callbacks would avoid
this.

[ ... ]

> +			if (wake_enabled) {
> +				wake_lvl =3D ioread16(chip->base + PT27_REG_WAKE_LVL);
> +				wake_mode =3D ioread16(chip->base + PT27_REG_WAKE_MODE);
> +				if (type & IRQ_TYPE_LEVEL_MASK)
> +					wake_mode |=3D BIT(hwirq);
> +				else
> +					wake_mode &=3D ~BIT(hwirq);
> +				if (type =3D=3D IRQ_TYPE_LEVEL_HIGH || type =3D=3D IRQ_TYPE_EDGE_RIS=
ING)
> +					wake_lvl |=3D BIT(hwirq);
> +				else
> +					wake_lvl &=3D ~BIT(hwirq);
> +
> +				iowrite16(wake_lvl, chip->base + PT27_REG_WAKE_LVL);
> +				iowrite16(wake_mode, chip->base + PT27_REG_WAKE_MODE);
> +			}

[Severity: Low]
Can updating PT27_REG_WAKE_LVL and PT27_REG_WAKE_MODE in two separate writes
while PT27_REG_WAKE_EN is armed latch a spurious wake status bit?  Unlike
pt27_irq_set_wake(), this path leaves WAKE_EN enabled across the intermedia=
te
state and does not clear PT27_REG_WAKE_STAT afterward.

Also, the file header comment states that WAKE is configured only by
irq_set_wake(), which contradicts this block.

[ ... ]

> +	iowrite16(wake_lvl,  chip->base + PT27_REG_WAKE_LVL);
> +	iowrite16(wake_mode, chip->base + PT27_REG_WAKE_MODE);
> +	if (on)
> +		iowrite16(BIT(hwirq), chip->base + PT27_REG_WAKE_STAT);
> +	iowrite16(wake_en,   chip->base + PT27_REG_WAKE_EN);
> +	return 0;
> +}

[Severity: Medium]
Does pt27_irq_set_wake() allow the controller to runtime-autosuspend with
PT27_REG_WAKE_EN armed when no request_irq() or gpiod_get() reference is
held?

Without a runtime PM reference, pt27_gpio_runtime_suspend() leaves WAKE_EN
armed and PCI direct_complete (along with DPM_FLAG_SMART_SUSPEND) skips
pt27_gpio_suspend__noirq(), pt27_gpio_resume__noirq(), and
pt27_gpio_resume().  Stale WAKE_STAT is not cleared, WAKE_EN is not disabled
when !device_may_wakeup(dev), and pt27_gpio_runtime_resume() later clears
WAKE_STAT without calling pm_wakeup_event() or replaying the wake IRQ.

[ ... ]

> +	do {
> +		scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
> +			pending =3D ioread32(chip->base + PT27_REG_INT_STAT) &
> +				  ~ioread32(chip->base + PT27_REG_INT_MASK) &
> +				  ioread32(chip->base + PT27_REG_INT_EN) &
> +				  PT27_GPIO_MASK;
> +		}

[Severity: Low]
Are the PT27_REG_INT_MASK and PT27_REG_INT_EN MMIO reads necessary on every
loop iteration?  chip->saved.int_mask is already maintained in RAM under
chip->gen.lock and PT27_REG_INT_EN is software-controlled, so avoiding two
non-posted PCIe reads per iteration would shorten hardirq latency and raw
spinlock hold time.

> +		for_each_set_bit(hwirq, &pending, PT27_NUM_GPIOS) {
> +			ret =3D IRQ_HANDLED;
> +
> +			if (generic_handle_domain_irq(chip->gen.gc.irq.domain, hwirq)) {
> +				dev_warn_ratelimited(chip->dev, "unhandled GPIO%u IRQ, masking\n", h=
wirq);
> +
> +				guard(gpio_generic_lock_irqsave)(&chip->gen);
> +				chip->saved.int_mask |=3D BIT(hwirq);
> +				iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
> +				iowrite32(BIT(hwirq), chip->base + PT27_REG_INT_STAT);
> +			}
> +		}
> +	} while (pending);

[Severity: High]
Can this unbounded hardirq loop lock up the CPU?

pt27_gpio_probe() sets girq->default_type =3D IRQ_TYPE_NONE and
girq->handler =3D handle_bad_irq, while pt27_hw_init() leaves INT_MODE0/1 a=
nd
INT_LVL at reset defaults (0 =3D active-low level).  If a consumer calls
request_irq() without IRQF_TRIGGER_* flags, __setup_irq() skips
__irq_set_trigger() and unmasks the line with handle_bad_irq still installe=
d.

When the line asserts, generic_handle_domain_irq() returns 0 for any mapped
descriptor so the masking fallback never runs, and handle_bad_irq() never
masks or acks the controller.  Because chip->irq uses IRQF_NO_THREAD, the
loop spins forever in hardirq context with local interrupts disabled.  A
stuck non-ONESHOT level IRQ unmasked by handle_level_irq() also keeps pendi=
ng
non-zero indefinitely.

[ ... ]

> +	chip->orig_dir_in  =3D chip->gen.gc.direction_input;
> +	chip->orig_get_dir =3D chip->gen.gc.get_direction;
> +	gc->direction_input  =3D pt27_dir_in;
> +	gc->get_direction =3D pt27_get_dir;

[Severity: Low]
Can reading /sys/kernel/debug/gpio race with runtime suspend and call the
unwrapped gc->get() (gpio_mmio_get_set()) while the device is in D3?

CPU0                              CPU1
gpiolib_dbg_show()
  READ_ONCE(desc->flags)
  /* GPIOD_FLAG_REQUESTED set */
                                  gpiod_free_commit()
                                    pt27_gpio_free()
                                      pm_runtime_put_autosuspend()
                                    clear GPIOD_FLAG_REQUESTED
                                  ...
                                  pci_pm_runtime_suspend() /* D3 */
  gpiod_get_direction()
  gpio_mmio_get_set()             <-- BAR0 MMIO in D3

gpiolib_dbg_show() holds no GPIO request or runtime PM reference, and
gpiod_free_commit() drops the PM reference before clearing
GPIOD_FLAG_REQUESTED without waiting for desc_srcu readers.  A BAR0 read in
D3 returns all-1s in debugfs and can trigger PCIe Unsupported Request / AER
errors.  Wrapping gc->get (or providing a runtime-PM-guarded dbg_show) with
pm_runtime_resume_and_get()/pm_runtime_put_autosuspend() closes the race.

[ ... ]

> +	ret =3D devm_device_init_wakeup(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable wake capability\n");

[Severity: Medium]
Does devm_device_init_wakeup() clobber PCI core's wakeup capability and
userspace policy?

pci_pm_init() already sets device_set_wakeup_capable() once at enumeration
based on PME# support while leaving wakeup disabled by default.  Calling
devm_device_init_wakeup() unconditionally forces should_wakeup to true on
probe, and its devm action calls device_init_wakeup(dev, false) on unbind or
probe failure, permanently clearing can_wakeup and removing the power/wakeup
sysfs attributes until the PCI device is re-enumerated.

[ ... ]

> +	ret =3D devm_gpiochip_add_data(dev, gc, chip);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register GPIO chip\n");
> +		goto err_pm_disable;
> +	}
> +
> +	ret =3D devm_request_irq(dev, chip->irq, pt27_gpio_isr, IRQF_NO_THREAD,=
 dev_name(dev), chip);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to request IRQ %d\n", chip->irq);
> +		goto err_pm_disable;
> +	}
> +
> +	/* Enable GPIO interrupts. */
> +	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_EN);

[Severity: Low]
Is there a publication window here where a consumer can request a GPIO IRQ
before the parent MSI handler is installed and PT27_REG_INT_EN is enabled?
Interrupts arriving in that window would be silently missed, and a
devm_request_irq() failure tears down an already-published gpiochip.

[ ... ]

> +	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
> +		pt27_save_regs(chip);
> +
> +		iowrite32(0, chip->base + PT27_REG_INT_EN);
> +		iowrite16(0, chip->base + PT27_REG_WAKE_EN);
> +		iowrite16(PT27_WAKE_MASK, chip->base + PT27_REG_WAKE_STAT);
> +
> +		if (device_may_wakeup(dev))
> +			iowrite16(chip->saved.wake_en & PT27_WAKE_MASK, chip->base + PT27_REG=
_WAKE_EN);
> +
> +		/* Flush posted PCI writes. */
> +		ioread16(chip->base + PT27_REG_WAKE_EN);
> +	}

[Severity: Medium]
Does unconditionally clearing PT27_REG_WAKE_STAT here lose edge-triggered
wakeups arriving during noirq suspend?

dpm_suspend_noirq() calls suspend_device_irqs() before
pt27_gpio_suspend__noirq().  Because chip->irq is requested without
IRQF_NO_SUSPEND and pt27_irq_set_wake() never calls irq_set_irq_wake() on
chip->irq, chip->irq is already disabled.  A wake-enabled GPIO edge arriving
in that window latches in WAKE_STAT and INT_STAT, then gets wiped here
without reporting a wakeup or returning -EBUSY (and pt27_restore_regs()
wipes INT_STAT on resume).

[ ... ]

> +	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
> +		wake_status =3D ioread16(chip->base + PT27_REG_WAKE_STAT) & PT27_WAKE_=
MASK;
> +		if (wake_status)
> +			iowrite16(wake_status, chip->base + PT27_REG_WAKE_STAT);
> +
> +		if (device_may_wakeup(dev))
> +			chip->resume_wake_status =3D wake_status & chip->saved.wake_en;
> +
> +		pt27_restore_regs(chip);
> +	}
> +	return 0;
> +}
> +
> +static int __maybe_unused pt27_gpio_resume(struct device *dev)
> +{
> +	struct pt27_gpio *chip =3D dev_get_drvdata(dev);
> +	unsigned long replay;
> +	unsigned int hwirq;
> +
> +	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
> +		replay =3D chip->resume_wake_status;
> +		chip->resume_wake_status =3D 0;
> +	}
> +
> +	if (!replay)
> +		return 0;
> +
> +	pm_wakeup_event(dev, 0);
> +
> +	for_each_set_bit(hwirq, &replay, PT27_WAKE_GPIOS)
> +		generic_handle_domain_irq_safe(chip->gen.gc.irq.domain, hwirq);
> +
> +	return 0;
> +}

[Severity: Medium]
Can pt27_gpio_resume() dispatch an already-serviced wake IRQ a second time?

pt27_gpio_resume__noirq() records chip->resume_wake_status and immediately
calls pt27_restore_regs(), unmasking and enabling interrupts.
resume_device_irqs() then runs before dpm_resume(), so an asserted
level-triggered wake line fires pt27_gpio_isr(), which services it without
clearing its bit in chip->resume_wake_status.  pt27_gpio_resume() then calls
generic_handle_domain_irq_safe() unconditionally, which re-enters the
consumer handler even for a masked threaded IRQF_ONESHOT level IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230071528.6015=
-1-Chloe_Chen@asmedia.com.tw?part=3D1
