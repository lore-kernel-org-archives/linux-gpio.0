Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560008;
	b=kY9Kp/lLbI7fbGPUnIeG1B27U4cGnE2//3T6Fx24TL7i0XwomPavZg2iSS6TyAgNAn9i
	 odXDY9MtcFZ+GENnOTx+YKbtMTHH+wwGt9MiNNJ0zlP8WbRbDLeIRIfpNOVw74SJ6ZiBE
	 z0o1wSbn8ktTweg/WFIAWTGt91vLD5bWnr3YKp1g4cX1iLdDCY6wDfo4xboKaiOn0zwzH
	 jv/58awZ3eNGdv2huOUoVOxFPGTahZx9ul+E/A50UdOSfHYGBXm+UOHDQIUrB47qvYzv/
	 3P1xn9lEOzmq3gAQVtThRR5XLjYatyB1j1o7+FxbXJ3xTMSyowX5Z/v/uKlKSAew3/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=muD6BFBGxl/i8jA8eLlsfZq6VMElBA9DgT/1A2SV2ZM=;
	b=pjjniFG3UFHU+mNqHMB0gd1wmkhuxKL3AWb7yWgaVO0T1u43JrKUMOO+tZxD7T6EBEFc
	 fo2CS5k0ArWpt04+tTQwjctKQcww/0buujSSCaxbqNa3vOSW39z90r6PNICAUks6Pgd3V
	 70cg+y7lbCOop285s73+cH8/mTmaTrcIY4IPPH08lIw01XwGi4DYgcnGJWYlYC2+LaVnW
	 ZC3PNfth5xImv0fNQAOGe6iJ8sFyaIr9l31Y58T4IGcnzGkz7MXqjMMcTUFPQB2tPlSIm
	 UTHSCKHRNFbecP/AnCesz+sX5SW9DSF2FsFyMw4e0od8eLz3cxg4YhBcu3aQaaCbrOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vvedjh1j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D48606A331
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 02:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vvedjh1j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797560007;
	b=mI8Pw+m1vP41tHynJxB7zKPmE3OsrnXUCSOEqBPQhx4oyzWOP/L9SJYtOkyGvMhLR20L
	 ryvD4hylmzGBsJSp4pF9qXsW6fd9BSF6jbjSEbrksBtQCrbHc61XV6jrHSWYJSxyzPH5w
	 WMrNnNE9iaAxmElbgKiULddhgTI7jfByWCPp22QPIldc4/Q4LHYMsWKKZzUobYhWrR4L1
	 JaGfZJ6P+SM1uS9CnH6NHhmTWRKIIL3ZVdnzRQbvpU6GAgQFqJbITbVX/NMVjrTS5lWAb
	 S4h1UCzrIdBYrRV++ccb4A7YF69FLfaDai46fBv1vIC3zj5u/p0mgpXDDhGcJC7RonQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797560007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=muD6BFBGxl/i8jA8eLlsfZq6VMElBA9DgT/1A2SV2ZM=;
	b=nftZe7QDCpV2THG5IZ9rrPqab2xD6WakSIF/Q5Q+F0z/9xLyMprpZkY+rtHNsQRHP6xy
	 80t8JS6olS3AU5+frtw0Cf2DwyTO9DK/B/ZNSAidbFeSdcBmZB5VX1+t6btwB+QARhNEu
	 Bu+bnut+CXj4l3EoTeZAGHjzqyqo3l41JbkbnaGgpKP2vasGrPJ9BrS2hAKSngEdKMkRu
	 +Qn8cM0/skFLm3Ccu5UemUKXNyRsBz8UIINXuesFdFn4gurpeN8AL64iQ6wN++53FFD6t
	 TXtIoaVKcWwURMI/hCA6pzIKv4oBT9YI3SeEE3BDjaBu5TzFP/TLg0Z1JHc0l6Wdblg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E2D71F000D9;
	Fri, 18 Dec 2026 02:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560007;
	bh=muD6BFBGxl/i8jA8eLlsfZq6VMElBA9DgT/1A2SV2ZM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Vvedjh1jAcyl6RM3nMzP7gkfGNFkT9EmxSa19wOVtD/cj+EAlAAjzobTgahnDIpl8
	 Jl3eXkXv8rgAje04O65tF1lSS9lgXbubWNxTLYEhIW8RviaYbT6Q+VjS0sXWG9ZXkt
	 eQmFzjjCptVZKzWaMbxueunmFROG/wAxAaXgyUMMjV0RCCAFSWJ75f2SYyInYHh8CN
	 zsOzzTBlFl5qNz8DeIv1IaNs/o3Xb92fQ/XLtL34yXIFV2400dc/iPLbbYqBHEfkOc
	 VHpWAWeImf2bxfPze03axDC3EIhGJm8TeVgpUijd6NuInXi+thTEACaS6sYF5iln9t
	 ONDsUTqnLPxAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDF142275;
	Fri, 18 Dec 2026 02:13:26 +0000 (UTC)
From: Tim Tang via B4 Relay <devnull+tim_tang.lecomputing.com@kernel.org>
Date: Fri, 18 Dec 2026 10:13:22 +0800
Subject: [PATCH] gpio: dwapb: Use chained IRQs for ACPI devices with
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
Message-Id: <20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com>
X-B4-Tracking: v=1; b=H4sIAMGWJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fSCzHzdVEuTpCQjE5MkU0MLJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAP40lCZoAAAA
X-Change-ID: 20261215-gpio-e94bb244b518
To: Hoan Tran <hoan@os.amperecomputing.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Lumin_Liu@lecomputing.com, braden_zhang@lecomputing.com, 
 linux-gpio@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
 Tim Tang <tim_tang@lecomputing.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797560006; l=2475;
 i=tim_tang@lecomputing.com; s=20261218; h=from:subject:message-id;
 bh=Brwc/2auhmqaKNMMcmTzvieXXDyk40CedOEiw7D4CqM=;
 b=jrmmjgrqDrH9FqwDZpmzHRtP+zGJWZw2e8eqmTs9863gsJg5BTK6lkA1BrB9v7mRUGhq7buAS
 v3EBxYQnW70CdAR/8TqfckUBmGE5LsvR9MUdd79coy1DvTRiLTDaCzK
X-Developer-Key: i=tim_tang@lecomputing.com; a=ed25519;
 pk=8cRLXsOY+iqiQcfsMLyppdC4MBVwET9YtVeQbApk5B4=
X-Endpoint-Received: by B4 Relay for tim_tang@lecomputing.com/20261218 with
 auth_id=1917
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

---
Signed-off-by: Tim Tang <tim_tang@lecomputing.com>
---
 drivers/gpio/gpio-dwapb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c
index 802088448953..e8fb4b904252 100644
--- a/drivers/gpio/gpio-dwapb.c
+++ b/drivers/gpio/gpio-dwapb.c
@@ -496,8 +496,13 @@ static void dwapb_configure_irqs(struct dwapb_gpio *gpio,
 	 * IRQ lane shared between several devices. In that case the parental
 	 * IRQ has to be handled in the shared way so to be properly delivered
 	 * to all the connected devices.
-	 */
-	if (has_acpi_companion(gpio->dev)) {
+	 *
+	 * The IP can also be configured with one interrupt per GPIO. Such
+	 * lanes are dedicated to the controller, so when more than one
+	 * parental IRQ is provided, handle them the same way as in the
+	 * non-ACPI case.
+	 * /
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


