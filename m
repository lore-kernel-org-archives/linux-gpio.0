Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102520;
	b=XXCYVoaE9pJAGgp1XWoHkX45LXr1gh75vuRSRwo6+lz5Exi7q8VJ5ruhAexvDH8Kj2dj
	 3c5ItBzJtPBSgN8Hu5W8bzDmEyC6cOlB8ltDe+Z7aj1qWh8KfrOAnu6SFHRIN91ErMSbI
	 bZ/i5XJglCIy96Jkl6ZTOT50rzafnE7Pqqy7hGf1pktuAS7BJNuMPxNC+JzGIsJSwpjrz
	 o/sUt9YmLYVZWdjEBefdNC0QQkLy3fjsxpXor7IPxvorRvSkp8jWmVDqfNsNjiJbTbWzO
	 xmhr9DyFvru9MVzO39/TJASyZOL2lVv/1zCSTJgx6yaU2ATDoVBLjiteXpwQt9J9idg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102520;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=1kDORFIiAhgt8hdWurLoSMZrUZoTsljOlNgGEjrtc+g=;
	b=WUSEo+LKau/3W+uFFS8K4Y5Z+x1b2BQoIJc29UEk4Hg/gKmIWHl6fnfaV9995NJOak+A
	 vb2sbM+g15bE6eXyJha9hHKEiRH0J1q6gIBj1/oWmzI/50w8gZkDzqkfcmgWbGIRJ7p8d
	 ItY/oKR+MmNalmgqW+R7o6gNKX6uUGdWQHPGABIvnuxkaCa8802aa7zkzjCih8ICJjANd
	 ppvGVU8Thk+h4sAKQluDeri5Vka/Y2Yfd0MIt1uYxGlf0GLMy9JJVhmcx1a/Jl5a3W+9Z
	 2jLe7es8gndr2MetkIK5cmuEceXRIIIzq7hNL4dvN+sII0H04bXJztFHRoQ2AMg6JzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnatv57a;
	arc=none smtp.remote-ip=91.218.175.100
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545D2606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 05:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnatv57a
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OzrAbmcBXuZDRRSxktzfLa6J6FCZunlgsS7OX3EviSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796102517; v=1; x=1796707317;
 b=qnatv57a79MOhoAnVCxJA+cdyyvEmCoOvpLIaNv3d6hQRlkEdv5dSAmI04Ho0l4pMUGk2pSc
 LLnqF+hnOTUWWOnxvFm2niqFPwJ2p/UyzmkXSTBpbRyHQKoB5wFHOrcJyyP5+on/L6WxYmZ5bTW
 YPmRpRQjTkCbIltur0AdHB5k=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 56dfc69976cad961;
	Tue, 01 Dec 2026 05:21:57 +0000
X-Mizu-Trace-ID: 56dfc69976cad961
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Tue, 01 Dec 2026 13:21:46 +0800
Subject: [PATCH] gpio: virtio: simplify with cleanup API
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvyJ7TlDRkL4SHSo324uKhgTi35NOw
 xxmGhTMhAUW1iBjpUIxDJETg/Peg0dObjgooWaphOQ+UeSV8jNgrNHotDWHMjCKlPGi97+tW+8
 fwI70KV0AAAA=
X-Change-ID: 20261201-gpio-virtio-5854ed485b25
To: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, virtualization@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

Use the scope-based cleanup API to replace the manual lock/unlock pairs
and the goto-based error paths:

 - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
   whole function and scoped_guard(mutex) covers the virtqueue add/kick
   section, so the error paths can return directly instead of jumping
   to an unlock label.
 - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
   around the disabled/masked/queue_pending updates.
 - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
   guard(raw_spinlock) with direct returns, dropping the 'ignore'
   variable and the unlock label.
 - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
   raw_spinlock_irqsave class.

No functional changes.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/gpio/gpio-virtio.c | 84 +++++++++++++++++++---------------------------
 1 file changed, 34 insertions(+), 50 deletions(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 1bd532caffae..ff4b694db9da 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -9,6 +9,7 @@
  * Viresh Kumar <viresh.kumar@linaro.org>
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
@@ -79,7 +80,7 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
 	 * Linux always accesses a GPIO line sequentially, so this locking shall
 	 * always go through without any delays.
 	 */
-	mutex_lock(&line->lock);
+	guard(mutex)(&line->lock);
 
 	req->type = cpu_to_le16(type);
 	req->gpio = cpu_to_le16(gpio);
@@ -97,37 +98,31 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
 	 * Virtqueue callers need to ensure they don't call its APIs with other
 	 * virtqueue operations at the same time.
 	 */
-	mutex_lock(&vgpio->lock);
-	ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
-	if (ret) {
-		dev_err(dev, "failed to add request to vq\n");
-		mutex_unlock(&vgpio->lock);
-		goto out;
+	scoped_guard(mutex, &vgpio->lock) {
+		ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
+		if (ret) {
+			dev_err(dev, "failed to add request to vq\n");
+			return ret;
+		}
+		virtqueue_kick(vgpio->request_vq);
 	}
 
-	virtqueue_kick(vgpio->request_vq);
-	mutex_unlock(&vgpio->lock);
-
 	wait_for_completion(&line->completion);
 
 	if (unlikely(res->status != VIRTIO_GPIO_STATUS_OK)) {
 		dev_err(dev, "GPIO request failed: %d\n", gpio);
-		ret = -EINVAL;
-		goto out;
+		return -EINVAL;
 	}
 
 	if (unlikely(line->rxlen != rxlen)) {
 		dev_err(dev, "GPIO operation returned incorrect len (%u : %u)\n",
 			rxlen, line->rxlen);
-		ret = -EINVAL;
-		goto out;
+		return -EINVAL;
 	}
 
 	if (rxvalue)
 		*rxvalue = res->value;
 
-out:
-	mutex_unlock(&line->lock);
 	return ret;
 }
 
@@ -246,11 +241,11 @@ static void virtio_gpio_irq_enable(struct irq_data *d)
 
 	gpiochip_enable_irq(gc, d->hwirq);
 
-	raw_spin_lock(&vgpio->eventq_lock);
-	irq_line->disabled = false;
-	irq_line->masked = false;
-	irq_line->queue_pending = true;
-	raw_spin_unlock(&vgpio->eventq_lock);
+	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
+		irq_line->disabled = false;
+		irq_line->masked = false;
+		irq_line->queue_pending = true;
+	}
 
 	irq_line->update_pending = true;
 }
@@ -261,11 +256,11 @@ static void virtio_gpio_irq_disable(struct irq_data *d)
 	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
 	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
 
-	raw_spin_lock(&vgpio->eventq_lock);
-	irq_line->disabled = true;
-	irq_line->masked = true;
-	irq_line->queue_pending = false;
-	raw_spin_unlock(&vgpio->eventq_lock);
+	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
+		irq_line->disabled = true;
+		irq_line->masked = true;
+		irq_line->queue_pending = false;
+	}
 
 	irq_line->update_pending = true;
 
@@ -278,9 +273,8 @@ static void virtio_gpio_irq_mask(struct irq_data *d)
 	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
 	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
 
-	raw_spin_lock(&vgpio->eventq_lock);
+	guard(raw_spinlock)(&vgpio->eventq_lock);
 	irq_line->masked = true;
-	raw_spin_unlock(&vgpio->eventq_lock);
 }
 
 static void virtio_gpio_irq_unmask(struct irq_data *d)
@@ -289,12 +283,11 @@ static void virtio_gpio_irq_unmask(struct irq_data *d)
 	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
 	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
 
-	raw_spin_lock(&vgpio->eventq_lock);
+	guard(raw_spinlock)(&vgpio->eventq_lock);
 	irq_line->masked = false;
 
 	/* Queue the buffer unconditionally on unmask */
 	virtio_gpio_irq_prepare(vgpio, d->hwirq);
-	raw_spin_unlock(&vgpio->eventq_lock);
 }
 
 static int virtio_gpio_irq_set_type(struct irq_data *d, unsigned int type)
@@ -344,7 +337,6 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
 	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
 	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
 	u8 type = irq_line->disabled ? VIRTIO_GPIO_IRQ_TYPE_NONE : irq_line->type;
-	unsigned long flags;
 
 	if (irq_line->update_pending) {
 		irq_line->update_pending = false;
@@ -352,12 +344,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
 				NULL);
 
 		/* Queue the buffer only after interrupt is enabled */
-		raw_spin_lock_irqsave(&vgpio->eventq_lock, flags);
-		if (irq_line->queue_pending) {
-			irq_line->queue_pending = false;
-			virtio_gpio_irq_prepare(vgpio, d->hwirq);
+		scoped_guard(raw_spinlock_irqsave, &vgpio->eventq_lock) {
+			if (irq_line->queue_pending) {
+				irq_line->queue_pending = false;
+				virtio_gpio_irq_prepare(vgpio, d->hwirq);
+			}
 		}
-		raw_spin_unlock_irqrestore(&vgpio->eventq_lock, flags);
 	}
 
 	mutex_unlock(&vgpio->irq_lock);
@@ -366,16 +358,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
 static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
 		       struct vgpio_irq_line *irq_line)
 {
-	bool ignore = false;
-
-	raw_spin_lock(&vgpio->eventq_lock);
+	guard(raw_spinlock)(&vgpio->eventq_lock);
 	irq_line->queued = false;
 
 	/* Interrupt is disabled currently */
-	if (irq_line->masked || irq_line->disabled) {
-		ignore = true;
-		goto unlock;
-	}
+	if (irq_line->masked || irq_line->disabled)
+		return true;
 
 	/*
 	 * Buffer is returned as the interrupt was disabled earlier, but is
@@ -383,17 +371,13 @@ static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
 	 */
 	if (irq_line->ires.status == VIRTIO_GPIO_IRQ_STATUS_INVALID) {
 		virtio_gpio_irq_prepare(vgpio, gpio);
-		ignore = true;
-		goto unlock;
+		return true;
 	}
 
 	if (WARN_ON(irq_line->ires.status != VIRTIO_GPIO_IRQ_STATUS_VALID))
-		ignore = true;
-
-unlock:
-	raw_spin_unlock(&vgpio->eventq_lock);
+		return true;
 
-	return ignore;
+	return false;
 }
 
 static void virtio_gpio_event_vq(struct virtqueue *vq)

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261201-gpio-virtio-5854ed485b25

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

