Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806583;
	b=30qTreHfFdiouLIKeXEZoyfYHy/JvYcyFH4nDx4Dh4L4ddIO9pffVXDWa7rI+pvWxa8P
	 /Ne6rvahgoGKsfhKiLeimCc+1LDlWYK/zVRh1Fj93zzYznGsEsHyTrXencZSu4NF8JS7n
	 Dz5Y38YOyZygDB9bW9IseH9wWXfJb1cqHY0Ww7p4H2Yq9S4Ar/B4EAySQXUKCDhIsYsbg
	 4/K5vx/2PhVEB5b7S6Ce/EJunmhm4psyZtn64HHLFAdFSqZCMA+20SsXa23g8EsR50nce
	 WIQOztpN5MhqzYiu5STlsNyZFH5ZjJ2CxyY3YM559L3WQza3UlRqmGYVJnVSBIWnkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806583;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=P+5O00Q8whJiwOHnNseaUmFGmkwiyrx96aDBG5T9Lrg=;
	b=HeMyjPO2tQHjgE13wCzQ0kcjTYXR8vUamanN8SH2reAtUabURksP+qM923YliBz0C7Wm
	 9PsgzuIbl2wwPQvw0BctoAh8tuZHliWlGtNZ+ECJ8AL4criHX8VnW4NdsAzpxE0hBOZ1P
	 pZoAvi7o7Lq57RVs57qVltRGqWukgFxjdTXkrJE8+ut8bXt1XdFuNx5Hc+FAE5mPrOz7J
	 EcEDtkFlyQaitc5kzTXB9LgCTPVbOUz6kuujVgv8xhrHoQJuZORDcPqEDHJmggg39q3yi
	 eXlQxCQdY6rvcJF5Mee00rZKiusWutOEnYZMRE0JiVPrW8jbq2KqCPB2i4aDpDe25Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RyzWFhxr;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23CF606A31D;
	Wed,  9 Dec 2026 08:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D23CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RyzWFhxr
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049b808e;
	Wed, 9 Dec 2026 16:56:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] gpio: tb10x: free the IRQ before tearing down the irq domain
Message-Id: <2F00E78E-9952-4D0D-B035-E08E37F11327@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:56:06 +0800
Cc: linux-kernel@vger.kernel.org,
 Sascha Leuenberger <sascha.leuenberger@abilis.com>,
 Christian Ruppert <christian.ruppert@abilis.com>,
 Kumar Gala <galak@codeaurora.org>
To: Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 linux-gpio@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a048d5903a1kunm920614733b2ee
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRpMVkhMTx9OGUNDGh8dQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RyzWFhxr4k5sWS0PeAxPM88I6xdeadGDacgSLGotaC981wCC5ZSi8lIfOETROOqOpW4lW7ppLvzI4xCHUQBpNCe/R7fuExMkLorfQYOdIzdvOiB0lfqw2aMIlrUSN40XlnKuTszhDx13LSEaCC1YqCRW1Hfpz9vkKPAd35zwjH4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=P+5O00Q8whJiwOHnNseaUmFGmkwiyrx96aDBG5T9Lrg=;
	h=date:mime-version:subject:message-id:from;

tb10x_gpio_remove() frees the generic irq chip and removes the irq
domain while the cascade interrupt, requested with devm_request_irq()
as IRQF_SHARED, is still registered.  The interrupt is only released
later by devres_release_all(), after remove() has returned.  An
interrupt arriving in between, or the handler call that free_irq()
makes for shared interrupts when CONFIG_DEBUG_SHIRQ is enabled, runs
tb10x_gpio_irq_cascade() with the dangling tb10x_gpio->domain pointer.

KASAN reports a slab-use-after-free read in __irq_resolve_mapping(),
called from tb10x_gpio_irq_cascade() through free_irq() when the driver
is unbound.  An excerpt of the report is included below the --- line.
It was reproduced by unbinding the driver in a QEMU VM running 7.4-rc6
with CONFIG_KASAN=3Dy and CONFIG_DEBUG_SHIRQ=3Dy.

Release the IRQ explicitly at the start of remove(), before the domain
is torn down, and move devm_request_irq() in probe() after the domain
has been created so that the handler can no longer run with a NULL
domain there either.

Fixes: c6ce2b6bffe5 ("gpio: add TB10x GPIO driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_SHIRQ=3Dy) with the =
driver
built out-of-tree from the 7.4-rc6 source and a stub device-tree node.
Unbinding the driver gives the report below in 3 of 3 boots of the
unmodified driver; with this patch applied, the same unbind produces no
warning or KASAN report (1 boot).

A reproducer is available privately on request.

[    5.662200] BUG: KASAN: slab-use-after-free in =
__irq_resolve_mapping+0x64/0x210
[    5.662210] Read of size 4 at addr ffff88800b8fb908 by task =
init.sh/76
[    5.662213]=20
[    5.662217] CPU: 1 UID: 0 PID: 76 Comm: init.sh Tainted: G           =
O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    5.662221] Tainted: [O]=3DOOT_MODULE
[    5.662223] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    5.662224] Call Trace:
[    5.662226]  <TASK>
[    5.662227]  dump_stack_lvl+0x68/0xa0
[    5.662235]  print_report+0xcb/0x5f0
[    5.662242]  ? __virt_addr_valid+0x19b/0x300
[    5.662249]  ? __irq_resolve_mapping+0x64/0x210
[    5.662252]  kasan_report+0x96/0xd0
[    5.662256]  ? __irq_resolve_mapping+0x64/0x210
[    5.662261]  __irq_resolve_mapping+0x64/0x210
[    5.662264]  generic_handle_domain_irq+0x10/0x20
[    5.662271]  tb10x_gpio_irq_cascade+0x74/0xb0 [gpio_tb10x]
[    5.662275]  free_irq+0x350/0x4c0
[    5.662281]  release_nodes+0x5a/0x90
[    5.662289]  devres_release_all+0xec/0x140
[    5.662295]  ? __pfx_devres_release_all+0x10/0x10
[    5.662299]  ? kasan_quarantine_put+0x84/0x1d0
[    5.662303]  device_unbind_cleanup+0x4d/0x120
[    5.662308]  device_release_driver_internal+0x25a/0x2f0
[    5.662313]  unbind_store+0xb1/0xc0
 ...
[    5.662465] Freed by task 76:
[    5.662466]  kasan_save_stack+0x24/0x50
[    5.662469]  kasan_save_track+0x14/0x40
[    5.662471]  kasan_save_free_info+0x3b/0x60
[    5.662474]  __kasan_slab_free+0x57/0x80
[    5.662476]  kfree+0x324/0x510
[    5.662478]  device_release_driver_internal+0x220/0x2f0
[    5.662481]  unbind_store+0xb1/0xc0
[    5.662483]  kernfs_fop_write_iter+0x1f3/0x2b0
[    5.662486]  vfs_write+0x5fd/0x7d0
[    5.662489]  ksys_write+0xc9/0x160
[    5.662490]  do_syscall_64+0x11a/0x610
[    5.662493]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
---
 drivers/gpio/gpio-tb10x.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpio-tb10x.c b/drivers/gpio/gpio-tb10x.c
index 3cd516ae9419..6aa790016eb3 100644
--- a/drivers/gpio/gpio-tb10x.c
+++ b/drivers/gpio/gpio-tb10x.c
@@ -158,12 +158,6 @@ static int tb10x_gpio_probe(struct platform_device =
*pdev)
 		tb10x_gpio->chip.gc.to_irq =3D tb10x_gpio_to_irq;
 		tb10x_gpio->irq		=3D ret;
=20
-		ret =3D devm_request_irq(dev, ret, =
tb10x_gpio_irq_cascade,
-				IRQF_TRIGGER_NONE | IRQF_SHARED,
-				dev_name(dev), tb10x_gpio);
-		if (ret !=3D 0)
-			return ret;
-
 		tb10x_gpio->domain =3D =
irq_domain_create_linear(dev_fwnode(dev),
 							      =
tb10x_gpio->chip.gc.ngpio,
 							      =
&irq_generic_chip_ops, NULL);
@@ -186,10 +180,21 @@ static int tb10x_gpio_probe(struct platform_device =
*pdev)
 		gc->chip_types[0].chip.irq_set_type  =3D =
tb10x_gpio_irq_set_type;
 		gc->chip_types[0].regs.ack           =3D =
OFFSET_TO_REG_CHANGE;
 		gc->chip_types[0].regs.mask          =3D =
OFFSET_TO_REG_INT_EN;
+
+		ret =3D devm_request_irq(dev, tb10x_gpio->irq,
+				       tb10x_gpio_irq_cascade,
+				       IRQF_TRIGGER_NONE | IRQF_SHARED,
+				       dev_name(dev), tb10x_gpio);
+		if (ret !=3D 0)
+			goto err_remove_generic_chip;
 	}
=20
 	return 0;
=20
+err_remove_generic_chip:
+	irq_remove_generic_chip(tb10x_gpio->domain->gc->gc[0],
+				BIT(tb10x_gpio->chip.gc.ngpio) - 1, 0, =
0);
+	kfree(tb10x_gpio->domain->gc);
 err_remove_domain:
 	irq_domain_remove(tb10x_gpio->domain);
 	return ret;
@@ -200,6 +205,7 @@ static void tb10x_gpio_remove(struct platform_device =
*pdev)
 	struct tb10x_gpio *tb10x_gpio =3D platform_get_drvdata(pdev);
=20
 	if (tb10x_gpio->chip.gc.to_irq) {
+		devm_free_irq(&pdev->dev, tb10x_gpio->irq, tb10x_gpio);
 		irq_remove_generic_chip(tb10x_gpio->domain->gc->gc[0],
 					BIT(tb10x_gpio->chip.gc.ngpio) - =
1, 0, 0);
 		kfree(tb10x_gpio->domain->gc);
--=20
2.43.0

