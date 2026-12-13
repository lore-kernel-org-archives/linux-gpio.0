Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797190931;
	b=tvtZTlUrBbC0vPg6aYaji2szAcgFVhFKLpaS0791hd4U9DkYtW8HmEipMo9xQDGiWo80
	 mmx7ZznARNvDQ1pBCVy92s5i5jPyvR85V0d2SkeOuCe2Qj1QyygsuPLeuuIlI9HMYG5J9
	 Ku8DGUEz3O4TZeN+3EuAyHt+JVfwvWGI4OOmM29HI+Laf3SpE0GjCpHa/Zm3q3Gu7Itkk
	 xpiqVHwvB47YkSMaNSF728f0VrKxYg1ONg96hIfEaSj8qwYqxfZde+tB9wbZA70EV0Qqn
	 zcXaDXJA6pUGaFngsQ/i3uRirBEh/uXXpaARtUMH/BsMbr6UeJYDn6lsPk/U287S47w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190931;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lSJJQFFk30JVgFuCqMickTOT6YrvRZjd6MT3dkC7ECo=;
	b=Rb48sa/295L+DprWvGRVCU3L+gWyV3mzLBuH7xYjdGQRIsBaCkLPDdUHofKtPCVqnSq0
	 KdX7X7TdbHdCUvbbnJK4C8EfC068AAim//nBc1UvT58zTidOxQqDlNpR/iJ1ZEWHhyaIT
	 mZjKuVSg8g551H5+PCvpamXSJcWziNfuw33aQfTHsrx8J2nIAQyhi1COIPGvqrLVlemFr
	 4r6Yujy7HzzL18/PtaDStGRsVr3GNnmFVqcOGc6h2MR93z0X50xrL9sdwoF+B8vrUJDSn
	 Sdor4R5ozZIo/ijxEvrwHxoeeQt3q6+hi0S9ibXyRbZVbpuEo8CekGMRLlwf2qF8Rlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIPkutxR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59044606A330;
	Sun, 13 Dec 2026 19:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIPkutxR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797190931;
	b=tKWOji3nZxbIZ8ijYKiEL7rRFwpfdYv2Ez5Wl8ys+QpmqSDXMe+bZhiURPwjTDUIUS/D
	 u7jE0uB/pBXqXpia8b4Vkk8A5mewUej8JtMEETq594BhAoTmB4AmlnYKxI7W70MnvZRKj
	 pHQC8HQWb1OJioz0WIkK7q9Cr2VM4ERhGINuAzPMpSC5G5A05uy+WTO4VCTT7pQ1qPsk6
	 QDPafm2mAfpNOQNH/Eoxy5TPE03bzEoNHEAbi2VG7HBPox0h15pxti45q4UCjwTg/pqha
	 TC/vX8lb8QNj0NssYMXxEtwPJLMv+qvdD3TkDsh5X32C0TonJfSWaZWy0SrOgF9OiuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797190931;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lSJJQFFk30JVgFuCqMickTOT6YrvRZjd6MT3dkC7ECo=;
	b=3FEuhU1uyJMj3yDUesE/IU/O9S15yvfnvAZbDC1xSbL7pIXeRCdJe1ajKzhmkj2V9kqr
	 DuqPTP607qPXV7kM+THDtEtv1woI5dnhDuEhMFDQ+XF6BTJPBq3K2/+qZjeKbeNIp/1zy
	 q3h7VJGAWWvMYrx8jd6BBeYT2ATCzblGrpO6aN9WD7iz/YgQLOV6oUQJDdqDX8cG1i+aE
	 ooekGCfrsGHznO8camQ4e76XOhEysieadbp33ccS85tJz/HDmSp4Ad/JW1f/XJW7MhVS9
	 q7XQqA0SFfZAk+Thxm1eOFKRYNhYfvWKV6XexG0+5+aezSrS9MDa2b1WPQWzQ3Efh0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79EB51F00936;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190931;
	bh=lSJJQFFk30JVgFuCqMickTOT6YrvRZjd6MT3dkC7ECo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DIPkutxR+7gGHOGbFL9itWA/prFrWGbLLskwsyRoyiEQtn56iSVo17BrYBGeS6fS8
	 CDiRfHpU+DjV+ZLiBL3RmdGpC4fxCGQSJgKosq9/rNT+xeJVLoPUiuVwODosFDYCFE
	 a2065QAA2nWPC1WXegkJOj/DIo9JHdL2+VJ54wZn6Xu1xUsIcuq0TzO7yZZqkuDzLQ
	 onyUXVvMycy+LnjxpsJ1DR6Ef+wgzLENYz8eXrVcsw7YpQvqiQcJWAywXFUQSkS9iW
	 bVxDOxNsf0Kdh7Zyd1Zyi+2mOSKxNbC49GNzOIzvq059bVt6L9CPriMc+7TWCrfbk8
	 6Pev3zLzCYshw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0364753667;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 22:42:09 +0300
Subject: [PATCH RFC 1/2] gpio: Allow gpiolib to request a dedicated cascade
 IRQ
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-cs75xx-gpio-parent-irq-v1-1-3df4e9476594@gmail.com>
References: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com>
In-Reply-To: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797190928; l=6100;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=eib+lyuUOqV+A4foMhHu9x6SzHa53gKBl1NOA1FNXVs=;
 b=4ZW84tC4d3AO4rG1zWEVMXSagQ2MkxOVt1NGjzG+QYpbS99+oKUYLkv1pdxBpWTJF/xvKFHLr
 SFAXaZxcPOgDEcJml+rMZ4WHynOJ0LK29FJZVBBecqPRuiG6CcZLm6q
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

For a removable GPIO bank, clearing a chained handler does not
wait for a running handler to finish using the bank's IRQ mappings.
Also, installing the handler after creating the domain leaves a
window where a consumer can already map a GPIO interrupt.

Let a non-sleeping GPIO chip with a single parent opt into a hard
IRQ action. Request the parent in the domain init callback and pass
the domain itself to the handler. This makes dispatch independent
of when gpiochip_add_irqchip() stores the domain in the GPIO chip.
A failed request prevents publication and retains the original error.

Free the parent before disposing of any mappings. Restrict this path
to immutable chips with simple domains and dynamic IRQ numbers.
Existing chained, nested and hierarchical users keep their current
setup.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/driver-api/gpio/driver.rst | 12 ++++++++++
 drivers/gpio/gpiolib.c                   | 41 ++++++++++++++++++++++++++++++--
 include/linux/gpio/driver.h              | 14 +++++++++++
 3 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/gpio/driver.rst b/Documentation/driver-api/gpio/driver.rst
index 3e53374c7e9f..ac2fb4ebba43 100644
--- a/Documentation/driver-api/gpio/driver.rst
+++ b/Documentation/driver-api/gpio/driver.rst
@@ -397,6 +397,18 @@ Cascaded GPIO irqchips usually fall in one of three categories:
   with IRQ enabled and the same work-around as for "CHAINED GPIO irqchips" can
   be applied.
 
+  A non-sleeping controller with a single dedicated parent IRQ can set
+  ``gpio_irq_chip.parent_irq_handler`` to let gpiolib request the IRQ with
+  ``IRQF_NO_THREAD``. This requires an immutable irqchip, a simple IRQ domain
+  and dynamic IRQ numbers. Mask the interrupt sources before registering
+  the GPIO chip and populate ``parents`` and ``num_parents`` as usual.
+
+  The handler receives the IRQ domain as its data argument and can get
+  the GPIO chip from ``domain->host_data``. Use that domain for dispatch.
+  The handler can run before the domain is published and before
+  ``gc->irq.domain`` is set. When removing the chip, gpiolib frees the
+  parent IRQ and waits for the handler before removing child mappings.
+
 - NESTED THREADED GPIO IRQCHIPS: these are off-chip GPIO expanders and any
   other GPIO irqchip residing on the other side of a sleeping bus such as I2C
   or SPI.
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index e41289ff191a..c0fdddb35a5a 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2058,6 +2058,38 @@ static const struct irq_domain_ops gpiochip_domain_ops = {
 	.xlate	= irq_domain_xlate_twothreecell,
 };
 
+static int gpiochip_request_parent_irq(struct irq_domain *domain)
+{
+	struct gpio_chip *gc = domain->host_data;
+	struct gpio_irq_chip *girq = &gc->irq;
+
+	return request_irq(girq->parents[0], girq->parent_irq_handler,
+			   IRQF_NO_THREAD, dev_name(&gc->gpiodev->dev), domain);
+}
+
+static struct irq_domain *gpiochip_create_cascade_domain(struct gpio_chip *gc)
+{
+	struct gpio_irq_chip *girq = &gc->irq;
+	struct irq_domain_info info = {
+		.fwnode		= dev_fwnode(&gc->gpiodev->dev),
+		.size		= gc->ngpio,
+		.hwirq_max	= gc->ngpio,
+		.ops		= &gpiochip_domain_ops,
+		.host_data	= gc,
+		.init		= gpiochip_request_parent_irq,
+	};
+
+	if (gc->can_sleep || girq->threaded || girq->parent_handler ||
+	    girq->per_parent_data || girq->parent_handler_data ||
+	    girq->num_parents != 1 || !girq->parents || !girq->parents[0] ||
+	    girq->first || gpiochip_hierarchy_is_hierarchical(gc) ||
+	    !(girq->chip->flags & IRQCHIP_IMMUTABLE))
+		return ERR_PTR(-EINVAL);
+
+	/* Install the parent action before publishing the child domain. */
+	return irq_domain_instantiate(&info);
+}
+
 static struct irq_domain *gpiochip_simple_create_domain(struct gpio_chip *gc)
 {
 	struct fwnode_handle *fwnode = dev_fwnode(&gc->gpiodev->dev);
@@ -2272,8 +2304,9 @@ static int gpiochip_add_irqchip(struct gpio_chip *gc,
 	gc->irq.lock_key = lock_key;
 	gc->irq.request_key = request_key;
 
-	/* If a parent irqdomain is provided, let's build a hierarchy */
-	if (gpiochip_hierarchy_is_hierarchical(gc)) {
+	if (gc->irq.parent_irq_handler) {
+		domain = gpiochip_create_cascade_domain(gc);
+	} else if (gpiochip_hierarchy_is_hierarchical(gc)) {
 		domain = gpiochip_hierarchy_create_domain(gc);
 	} else {
 		domain = gpiochip_simple_create_domain(gc);
@@ -2338,6 +2371,10 @@ static void gpiochip_irqchip_remove(struct gpio_chip *gc)
 	if (!gc->irq.domain_is_allocated_externally && gc->irq.domain) {
 		unsigned int irq;
 
+		/* Drain parent dispatch before disposing of any child IRQ. */
+		if (gc->irq.parent_irq_handler)
+			free_irq(gc->irq.parents[0], gc->irq.domain);
+
 		for (offset = 0; offset < gc->ngpio; offset++) {
 			if (!gpiochip_irqchip_irq_valid(gc, offset))
 				continue;
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 37e552bab309..3da57bfab650 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -5,6 +5,7 @@
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/err.h>
+#include <linux/interrupt.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
 #include <linux/irqhandler.h>
@@ -179,6 +180,19 @@ struct gpio_irq_chip {
 	 */
 	irq_flow_handler_t parent_handler;
 
+	/**
+	 * @parent_irq_handler:
+	 *
+	 * Optional hard IRQ handler for a single dedicated parent interrupt.
+	 * The argument passed as dev_id is the GPIO IRQ domain. Its host_data
+	 * points to the GPIO chip. The handler may run before @domain is set.
+	 *
+	 * Use with an immutable IRQ chip, a simple domain and dynamic IRQ
+	 * numbers. Mask all sources before registering the chip. Do not set
+	 * @parent_handler or its data fields when using this callback.
+	 */
+	irq_handler_t parent_irq_handler;
+
 	union {
 		/**
 		 * @parent_handler_data:

-- 
2.53.0


