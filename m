Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556220;
	b=kd2BNth30lcQEG5nYNAlbZSjHe+HZ9EFBQCfbruVmNT1mMWh6n2mjZ1KqmDWXBsndlCa
	 wvrh0z3WExwgnf2IPAyoje7lHS8iMZiV9xxQDwD462orIZYeRJjJTcih59K9aJq/ulvg4
	 mPs0WwoA0+g5JENKSJJU3fG1o/qRSXjrEKZyAQVBAkSlBLWmMqhjkDsPbS6cq4awkq7tx
	 OI4f4qL7MJxXXd0hLGMmfaF06LmLs0GFYSLTnlC6uL3XNJ7dZwAZ8nOPawz2kaIsMTCnv
	 ZmWAiUYFo+zCebP0RFrG5mEA8VaISce0Am0VrcBQs6bTLoCZMt8l9+ioVebcxWzmcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zw6X7Gdb1n3aDZRHL6zcQBrfJ0xCpVftWsVpVGdU45I=;
	b=mTSCprhufLRmQjU5cBSOi/O6eI5CyHHYGsmwJ3A9giYPGvEWVHhE97duv7EZyGSGhTA/
	 5bKGCOeLqrZj72fCLsKiO/QI1p3HmGaxeXXYtQ00T7r/6/uG8WTXychBa+PjAf+Ezvs0f
	 QIMux5xTMU5vqof7PSbEFwOyUc8nakPl1ff+cKuN4PzhYP5aECz6PFloJ9H9imcvjzUQH
	 pszyAysIq0QmRqcc0OM5pcMTfHALroZxBKD1fk6b2uj+PTxfVDeCijyqeHwnFV43BpIvp
	 5QnQzvuvvR6k1WQQ1ZcqHROghEzTUKxOJS6G23C+Ps/VcBwJG1nOIozyQx49A1yutKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzj5Oxfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788E2606A6A0
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzj5Oxfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6251F000DD;
	Fri, 18 Dec 2026 01:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556220;
	bh=zw6X7Gdb1n3aDZRHL6zcQBrfJ0xCpVftWsVpVGdU45I=;
	h=From:To:Cc:Subject:Date;
	b=Wzj5Oxfxb9ZIEVyFYeLKiC7YGMoYb3EsgujIs91V2bI+3k6AbcCfAoSQt6eLvCFe0
	 gNxenD2WBI231ZXU+tBHK8PAo9glnJcERxqpPy6rDez2p0eV68rAnriDYZS90/ORSb
	 yhSi7JeCemQM6pFmfpbPzsLm9y5IWEDPxmlmC1OyHB4PoJuYKn6pnwJMy4FtsX02IM
	 wkzMgqGBg8XhGlc46wNhTUJRG/zheCejB1sVTGt5SyVhdmxcQMg9IPbvMRzJVoRE2E
	 5A5a0XIGyNgiQxpb6Yw+jbrX77iuwCUahXTJXszGIG45zg+zVo8fd1k7ObNb14Vi+G
	 xgxwTm6F1Rcuw==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH] gpio: mlxbf2: Do not take a mutex in the direction callbacks
Date: Thu, 17 Dec 2026 20:10:18 -0500
Message-ID: <20261218011018.1671088-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The BlueField-2 GPIO chip does not set can_sleep, so consumers may drive
its lines from atomic context. Its direction_input() and
direction_output() callbacks take yu_arm_gpio_lock_mutex before the
chip spinlock. gpiolib calls these callbacks not only from
gpiod_direction_*(), but also from gpiod_set_value() on a line requested
as open drain or open source, which gpiolib drives by switching the line
between input and output.

w1-gpio requests its line as open drain by default, and w1_read_bit()
drives it with interrupts disabled, so each 1-Wire search that finds a
device on the bus calls mutex_lock() with interrupts off:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 0, irqs_disabled(): 1, non_block: 0, pid: 79, name: w1_bus_master1
  preempt_count: 0, expected: 0
  RCU nest depth: 0, expected: 0
  locks held by w1_bus_master1/79: 3, on CPU#2:
   #0: ff11000005977190 (&dev->mutex#3){+.+.}-{4:4}, at: w1_process+0xd0/0x360
   #1: ff11000005977218 (&dev->bus_mutex){+.+.}-{4:4}, at: w1_search+0x102/0x530
   #2: ff110000037ab6f8 (&gdev->srcu){.+.+}-{0:0}, at: gpio_set_open_drain_value_commit+0x89/0x590
  Call Trace:
   <TASK>
   dump_stack_lvl+0x54/0x70
   __might_resched+0x339/0x490
   __mutex_lock+0x9b/0x1450
   mlxbf2_gpio_direction_output+0x26/0xf0
   gpio_set_open_drain_value_commit+0x256/0x590
   w1_touch_bit+0x115/0x220
   w1_triplet+0x9d/0x160
   w1_search+0x187/0x530
   w1_search_process_cb+0xb1/0x2c0
   w1_process+0xe4/0x360
   kthread+0x316/0x3e0
   ret_from_fork+0x266/0x570
   ret_from_fork_asm+0x1a/0x30
   </TASK>

Writes to the direction_atomic attribute of gpio-virtuser, and to its
value_atomic attribute on an open drain line, reach the same mutex from
hard interrupt context. When the mutex is contended, the caller can be
put to sleep in atomic context.

The mutex is private to this driver. In the direction callbacks it only
serializes the arm_gpio_lock handshake and the mode register writes
between the GPIO blocks, and nothing in that section sleeps. Protect
that section with a raw spinlock instead, taken inside the chip lock,
which already has interrupts disabled there. The mutex stays in
mlxbf2_gpio_get_lock_res(), which requests and maps the register at
probe time and can sleep.

Marking the chip as sleeping would not fix the w1-gpio case:
gpiod_set_value() only warns about a sleeping chip and then calls the
same callbacks. It would also push every consumer onto the sleeping
accessors although the value callbacks take no mutex.

Found while looking for other instances of a report from slockdep.

Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO controller")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mlxbf2.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index ed724d544c03d..573e019c75e75 100644
--- a/drivers/gpio/gpio-mlxbf2.c
+++ b/drivers/gpio/gpio-mlxbf2.c
@@ -86,6 +86,7 @@ static struct resource yu_arm_gpio_lock_res =
 	DEFINE_RES_MEM_NAMED(YU_ARM_GPIO_LOCK_ADDR, YU_ARM_GPIO_LOCK_SIZE, "YU_ARM_GPIO_LOCK");
 
 static DEFINE_MUTEX(yu_arm_gpio_lock_mutex);
+static DEFINE_RAW_SPINLOCK(yu_arm_gpio_lock_spinlock);
 
 static struct mlxbf2_gpio_param yu_arm_gpio_lock_param = {
 	.res = &yu_arm_gpio_lock_res,
@@ -133,7 +134,6 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs,
 {
 	u32 arm_gpio_lock_val;
 
-	mutex_lock(yu_arm_gpio_lock_param.lock);
 	/*
 	 * Disable interrupts before taking the chip lock. The GPIO irq
 	 * callbacks take this lock while holding the irq descriptor lock,
@@ -142,6 +142,7 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs,
 	 * can deadlock if a GPIO interrupt arrives on this CPU.
 	 */
 	gpio_generic_chip_lock_irqsave(&gs->chip, *flags);
+	raw_spin_lock(&yu_arm_gpio_lock_spinlock);
 
 	arm_gpio_lock_val = readl(yu_arm_gpio_lock_param.io);
 
@@ -149,8 +150,8 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs,
 	 * When lock active bit[31] is set, ModeX is write enabled
 	 */
 	if (YU_LOCK_ACTIVE_BIT(arm_gpio_lock_val)) {
+		raw_spin_unlock(&yu_arm_gpio_lock_spinlock);
 		gpio_generic_chip_unlock_irqrestore(&gs->chip, *flags);
-		mutex_unlock(yu_arm_gpio_lock_param.lock);
 		return -EINVAL;
 	}
 
@@ -165,11 +166,11 @@ static int mlxbf2_gpio_lock_acquire(struct mlxbf2_gpio_context *gs,
 static void mlxbf2_gpio_lock_release(struct mlxbf2_gpio_context *gs,
 				     unsigned long flags)
 	__releases(&gs->chip.lock)
-	__releases(yu_arm_gpio_lock_param.lock)
+	__releases(&yu_arm_gpio_lock_spinlock)
 {
 	writel(YU_ARM_GPIO_LOCK_RELEASE, yu_arm_gpio_lock_param.io);
+	raw_spin_unlock(&yu_arm_gpio_lock_spinlock);
 	gpio_generic_chip_unlock_irqrestore(&gs->chip, flags);
-	mutex_unlock(yu_arm_gpio_lock_param.lock);
 }
 
 /*
-- 
2.53.0

