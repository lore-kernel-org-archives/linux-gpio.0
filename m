Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565721;
	b=WoCQ9SVZUUCNy3NKYGCqsc5DptNd5Cm2oXJdaxkNrOtdJa+9IhpOxoidTu9+QTn9rtlR
	 ZEA7TZCMEew8U+syYb0+7qN5MRp/HBYUFyn4/oixYrzs2Auk0HS/gJncIBSXVc0tcuFJ+
	 xOrgcwzDBGUuBEhasZ+diuzTIbTR5c6urTUHRXXOOPYRwZnsMBzInE1GC/dpSqGod3eWo
	 N0Chv7mcJRQ1R0e60B0WEVI09isTj9XgXQ2Oskq0Dg7MEEu8LWjX5kIrYI3jGfzgk9w/u
	 vS8rmByFPD865aRx2n5/7h0Ib0z1gFeU6z8+32ErhqVGiSqZkR1zi7p0a9SsuH13BVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIljlZwI9jk7gA3AAdtMDSbc5ZVz0qrIi/WKz7Tejbs=;
	b=IpuRZ+c26Eb7l37JPL/Q5uPyeeC6H4TQffcEPmpVeV/Ks0KkJ1UBL/uC90hdN6F9lxPR
	 12zRi2u8NKF2/7eh6tTkEfb2NDcCO0tm1oPOgli2XFTf/nEtA6SOP6mLL6tOjGxbrluai
	 qAkkOed8ScAo9saffhK+o6pRhRMTiHQZ0I0LzmG7aXD7spo3qOCbnGvo8AbN+sF1BcMK4
	 2lrMPh0uduwilMRIorHHemAaTUJdI+OrkNdIq39JrIs3oVcpWy2OiGJ1xG9PD+J8ey46c
	 acT+KYcWTcYpYqDtxd8eUFiSQrvR9EWAiSBrZGXm4Hkutxjfl/Etmbu88hKlvhLobkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7xJwhUK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0256B606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 03:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7xJwhUK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797565720;
	b=18qaYrlpAPzbahinkWrMtmzIggv1jFLRUze+bQPzcW7hCSkfdSy37gliGrZCSl5PRLO1
	 Bh/6wJC+QR9X++xzn5cFTfI2Ls/LYD8uEq/Wvy5I1PdlerpSv4X8VGaFlAU+TgisFR1bE
	 y1t+mpuZndXnkDNV1fzUPnqALfQ0jziYK3b2kwpxMQ7cSh7vONhBDjpEOomekdoxb/aty
	 gf/HexkMgZZZMsf4MRPKiVkoGRjpZx3L9vAHXVbj5peoMSmTcqBYU/wyC1Oe43+IRLUK/
	 ygLzqfQKqS/tfZbixOUEdNGrFLwzqsKvtaASPEX4IRu38owsweA6BrBAW8BkiZ9K4wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797565720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIljlZwI9jk7gA3AAdtMDSbc5ZVz0qrIi/WKz7Tejbs=;
	b=o1kNSDfDkZEO+GB38z/EnHPP/qgaMkRn+5vFVp9CliyOJGYw/kiNmfgu1GP2Dx77d1NF
	 Q5PVP5Tq1JivPN+AdZUV5F60+OVX79u+g16L+Rdk6111nsK4NkPN4PqXTSFEcBRlvhOop
	 K5Y8uEmemrxyo0R2ox9LafvDT4C/t/diOs2WP3T5p/5DjNrpIdA8DE7VREiGO2Gdgh5+n
	 pMHUp/N/vmLfAzJFngXW7oU1b56prEJXHW+5AdNTZt/2S7+WFifMV38iARzS5Ub5dbCda
	 2kwk5mstlbvZFQc85Ym8R2l7EmEQ20RjR5JHsGcy+QvnRmlNG6N9B1oQcrkjzZgZo2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 113C81F000D9;
	Fri, 18 Dec 2026 03:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565720;
	bh=tIljlZwI9jk7gA3AAdtMDSbc5ZVz0qrIi/WKz7Tejbs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d7xJwhUKlulL0vpQN9X3eEQT+mDi8B/4MsBHHCmxp+gKHK3zwvbcrs9hIWZs4YWhU
	 BTj7G/wY8ecrJzncqQwWF5mCFRfIWOji4rOcpC7Gf8kdbLIQcXntHPY/k4UccoT1AY
	 7VsZCK8OKVjE0EonFN+/K6RYWS1hQ+kMs0xwpxjTrQuqy0X+6G0DwzeLO9dmiXTjCN
	 E/0yMcgEwATI7mJlaLDJ7nUdex3zer26auHyctmCm1A22wtimzIjdKHZh1af23C2VM
	 65dUewkFx15PwuzCfMQ8XmUuQ8wyJenS83blBcJX2OO6zlmVl/8sSB0qjLjf07NSZ2
	 akU7xaLjMUU4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 822C847420;
	Fri, 18 Dec 2026 03:48:39 +0000 (UTC)
From: Tim Tang via B4 Relay <devnull+tim_tang.lecomputing.com@kernel.org>
Date: Fri, 18 Dec 2026 11:48:39 +0800
Subject: [PATCH v2] GPIO: dwapb: Fix IRQ setup for ACPI devices with
 several interrupts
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
Message-Id: <20261218-gpio-v2-1-7cd28bddc197@lecomputing.com>
X-B4-Tracking: v=1; b=H4sIABatJGsC/zWOyw6DIBBFf8WwLo1QENpV/6NxwWNQmlYMqGlj/
 PeCprt7k3PPzIoSRA8J3aoVaZUgB1Qbqo0AIZxUrCGU28aqi1A1k7k5ENYyDZShU4UiLD75MOQ
 dzdX0augAe1s8tKaZJxx3ow8YrkxrypjmRJblGMH5z3760R49zfoJZirbQvQ+TSF+998WUri/U
 h7KhWCCmeNWEE6h4er+AhPe4zz5oTvnhNpt2343E0WE5AAAAA==
X-Change-ID: 20261215-gpio-e94bb244b518
To: Hoan Tran <hoan@os.amperecomputing.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Lumin_Liu@lecomputing.com, braden_zhang@lecomputing.com, 
 linux-gpio@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
 Tim Tang <tim_tang@lecomputing.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797565718; l=2790;
 i=tim_tang@lecomputing.com; s=20261218b; h=from:subject:message-id;
 bh=IA9FoDarGkWgiMbptWB+Hlmq4QV63Z6pMQtFRCN417o=;
 b=cryHh/D+sUCCZSUYMURhkEY/tUnFWlwaAYhdIg6VzUUBbJB4L1SYInwt6/gEGVTFgqktqcMOm
 sPkZHA9PvkUAUJ5qExOAiTiq2D5DWOhDzFbio24lukwwP8SU9cTr9Do
X-Developer-Key: i=tim_tang@lecomputing.com; a=ed25519;
 pk=RqPrrNVWyACA2PHJDf3kDMf8EWDc99jxP9G48jvGaCA=
X-Endpoint-Received: by B4 Relay for tim_tang@lecomputing.com/20261218b
 with auth_id=1919
X-Original-From: Tim Tang <tim_tang@lecomputing.com>
Reply-To: tim_tang@lecomputing.com
Content-Transfer-Encoding: 7bit

From: Tim Tang <tim_tang@lecomputing.com>

Since commit c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks
in get_irq() and configure_irqs()"), every ACPI-enumerated DesignWare
GPIO controller is assumed to have a single parental IRQ that may be
shared with other devices. Only the first interrupt is requested, with
IRQF_SHARED and dwapb_irq_handler_mfd(), and any other one is ignored.

This does not hold for all platforms. The DW_apb_gpio IP can be
configured with a dedicated interrupt output per Port A GPIO (see the
GPIO_INTR_IO parameter in the databook), and the firmware then
describes them as several Interrupt() resources in _CRS. The driver
already collects all of them in dwapb_get_irq(), and the non-ACPI path
installs a chained handler on each of them, but on ACPI the remaining
ones are never requested. The GPIOs behind them can be configured as
interrupt sources and gpiod_to_irq() succeeds, but their parental
interrupts are never enabled, so the events are not delivered.

Handle the interrupt as shared only when a single one is provided,
which is the case the existing comment describes. When there are
several, they are dedicated to the GPIOs, so use them as the parental
IRQs the same way as in the non-ACPI case. Platforms that provide a
single interrupt are not affected.

Fixes: c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in get_irq() and configure_irqs()")
Signed-off-by: Tim Tang <tim_tang@lecomputing.com>
---
Changes in v2:
- Fix unclosed block comment in dwapb_configure_irqs() (v1 build breakage)
- Add Fixes: tag for commit c1b291e96a6d

- Link to v1: https://patch.msgid.link/20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com
---
 drivers/gpio/gpio-dwapb.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c
index 802088448953..009ec4e5fbf6 100644
--- a/drivers/gpio/gpio-dwapb.c
+++ b/drivers/gpio/gpio-dwapb.c
@@ -496,8 +496,13 @@ static void dwapb_configure_irqs(struct dwapb_gpio *gpio,
 	 * IRQ lane shared between several devices. In that case the parental
 	 * IRQ has to be handled in the shared way so to be properly delivered
 	 * to all the connected devices.
+	 *
+	 * The IP can also be configured with one interrupt per GPIO. Such
+	 * lanes are dedicated to the controller, so when more than one
+	 * parental IRQ is provided, handle them the same way as in the
+	 * non-ACPI case.
 	 */
-	if (has_acpi_companion(gpio->dev)) {
+	if (has_acpi_companion(gpio->dev) && pirq->nr_irqs <= 1) {
 		girq->num_parents = 0;
 		girq->parents = NULL;
 		girq->parent_handler = NULL;

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261215-gpio-e94bb244b518

Best regards,
--  
Tim Tang <tim_tang@lecomputing.com>


