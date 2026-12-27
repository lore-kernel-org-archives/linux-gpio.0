Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380058;
	b=xEXB5cmwRIljoDu7TEtG3m7hzMdy3yBOU9pJhBgrrMu+S6rzun9rKUd04IZsSnOjcUsP
	 VItpLBPdNeew6L81yMvYZ2oZuXMCaZo+GSW72LEj5Hp16t8CfAJSgIJnCko+soyrOLZ37
	 M9bb926mR+TFyyq8lvtspZaGJcgUVXld247RnJ/7UgsEFpyoNQ+wxzt7y01TetTQ0WLJY
	 JzjcVBz0VtUQJOOjxoLPgPuOG58cfc5GNOyBd452XvZn8XLwLdEJBMikpaAEoX4wCA4nE
	 KIIPG8nmRIQ101IiRdjCCb+UV3Xm9E+opDIuOrutQncmTNn73G6KYdQi2QHSRoelidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8wOIZXIP8Voh9AYre79dWSUs57ZDjcVoGhjksbHQZWw=;
	b=ajg7w2eKkOuz46ezbuuo9RBqhMcpC+Mx6UGiead7awFunZBKwQHlF5wjlZdZF70AhIIR
	 i+8oUDTaW73MYOAIAb/yHNLYKmgyLu5/rW1OrnkDA6zbZmudX332XK3hQibQmLRdDx2rH
	 72RXAgQieh331ERqUn2LFUXmwq2XKTsYmBPZnlRD1WOMqvSb/aR/6Vzji07v34Wb0SXrd
	 EkdrPIb85J8RnMoa0En3/b35IVF83BU0CDdzEEI9aznzMS0FV20XXsV/Zon5CFgnhMV52
	 6p9VFXPlIAiiQPSiRAf5tadO8+AHYml/e/tSaH3/lhkO17iQhYWUyIhhzV1Pnw1VvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOlRgOhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97395606A337;
	Sun, 27 Dec 2026 14:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOlRgOhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7461F00AE8;
	Sun, 27 Dec 2026 14:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380058;
	bh=8wOIZXIP8Voh9AYre79dWSUs57ZDjcVoGhjksbHQZWw=;
	h=From:To:Cc:Subject:Date;
	b=TOlRgOhu5EkHV2vLdkF0mNtOtdm/CRLJqBI26+VrASOLJLbDMUcfLJcNZt2x26cX8
	 MHk9KVdYsU7E35agrY/qeWDEPacPk7eTVU8SaBILn72gQN0XUEc0Qik1bIxFwuBNDh
	 LycyDlhVLtvOh/oHySbLof6rk0mKWqN4lOEDOMrwEKyucwK8l9QtqPPGZGO4qOUCEg
	 qE+fbfFafTF+03/DrDRtYGR51NsT0ZDAAkbsReT3oroaa97PMUjd9BqkfGNU7xlQ7R
	 3XZat5zH5wzTiTu7HTsBTKzmkTwFfzr+i+cR70SWq2ACiPHwZRV8igl77ziNd2mofY
	 qEVzJ621JYaUA==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Nicolai Stange <nicstange@gmail.com>
Subject: [PATCH] pinctrl: core: don't hold the mutex while removing the debugfs files
Date: Sun, 27 Dec 2026 09:00:56 -0500
Message-ID: <20261227140056.3384851-1-sashal@kernel.org>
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

Unregistering a pin controller while one of its debugfs files is being
read can hang both tasks forever. Everything that needs the mutex of the
controller or the lock of its device then hangs behind them. Unbinding
the driver, unloading it and removing the device can all trigger it:

  INFO: task sh:402 blocked for more than 15 seconds.
   wait_for_completion+0x1fa/0x440
   debugfs_remove+0x51/0x70
   pinctrl_unregister+0x66/0x4d0
   device_release_driver_internal+0x396/0x6e0
   unbind_store+0x152/0x180
  INFO: task dbgread:413 blocked for more than 15 seconds.
   __mutex_lock+0x5ea/0x1400
   pinctrl_pins_show+0xe7/0x5e0
   seq_read_iter+0x45d/0xb10
   full_proxy_read+0x103/0x1a0
  INFO: task dbgread:413 is blocked on a mutex likely owned by task sh:402.

pinctrl_unregister() removes the debugfs directory with pctldev->mutex
held, and debugfs_remove() waits for the reads that have started.
pinctrl_pins_show() and five other show functions take the same mutex,
so a reader that waits for it never finishes. The removal moved under
the mutex when the mutex became per controller, and it can deadlock
since debugfs_remove() waits for running handlers.

Remove the directory without the mutex, which protects nothing there:
device_root is set once, when the controller is enabled, and what the
show functions use is freed only after the directory is gone.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 42fed7ba44e4 ("pinctrl: move subsystem mutex to pinctrl_dev struct")
Fixes: 49d200deaa68 ("debugfs: prevent access to removed files' private data")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 drivers/pinctrl/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index 4968747a9650d..326c952fa706e 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -2339,9 +2339,11 @@ void pinctrl_unregister(struct pinctrl_dev *pctldev)
 	if (!pctldev)
 		return;
 
-	mutex_lock(&pctldev->mutex);
+	/*
+	 * Not under pctldev->mutex: this waits for the readers of the debugfs
+	 * files that are running, and they take that mutex.
+	 */
 	pinctrl_remove_device_debugfs(pctldev);
-	mutex_unlock(&pctldev->mutex);
 
 	if (!IS_ERR_OR_NULL(pctldev->p))
 		pinctrl_put(pctldev->p);

base-commit: e2e6bdaa6ae6e78b30c8bbce186cffeb6a6e4d3f
-- 
2.53.0

