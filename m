Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766731;
	b=F9suwV6ou/9jQhDatO1r4E6vQZzG7gKv5E5h/5PcZnHDNVZWL5XX0e+LJ9oQUaX5fKXI
	 G+rk4tJzmDyuzdqpPQN82Td1UaIJo6Fa6BMwBsML0hEddOGchZe0Nt/gK5DWOl08wd3pp
	 Oqnb14cixjc/3uOuud0eJd8wOKsdHnaHpNs1QY0XVomglaHsaHUNVEPwSL7pZ5tN36TmP
	 +E2FlEUm3zWTHp7rlyrk4oIdN6hOLZmHcivzr6KfGzgwFrOoI0w9qgs9aU/T4rNECf/dk
	 RtLA4d+JHyAazWIINPABfoPDjaIfjEQFwO3Kv5evfj8b9tKyPPJjR04NB0pekJFkvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QxC5udzmewKy9LASOvewQWX3WygPtiOlrDgaNiX/ugA=;
	b=Nz3RMuEoJsjM4tte1iSnarQeod3PpESkPOrG9AncjScRQcGtwEziCE3jrbASEx041p70
	 NOR3vHfTE8zjZvzkLS/90NMuqcpBbIf/R78G0c1WnrypIr/erv8E2OFp953cezDQ/keiY
	 7ba0IY7hcXlB3dHbPEukn1J1oJQQDOPmh4n8jasofUkmnPFE+Upo9fbS78tmX8amxg4ij
	 CcdT5ItmaOYm2v3DGM0YyB5IiQqoF3Z2IngHmIGHoqqFB+Shfnx8OJ5UBbUr6iULMsop8
	 T6n0SaTlTMryvCEMlICsJwm4fWNJ4HN09uG9F9ZCKAE3RRg4XqI5cIWf+T4NKHw8liA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EAsKLQxp;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF63606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 11:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EAsKLQxp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797766731; x=1829302731;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=wZCtTNP2qUkoPGIEdXNuAebY5+MBBSsoNI1SZrhfeMg=;
  b=EAsKLQxpVihb4ns+FqKKx2ltItCUtvkKm5P8+hXoJYP6yhSg6M6d9r/a
   n4u7JCh8B9Tq7Kvgf4FFsdA4PEtZXt/2jwqzLfLvN7J/ITDzLXtHjgzP5
   jv3RQ8R1kGkFGviFKaW3UCCk2EOULW+EmA0ATptINn1P8bDMx/dbnGqo2
   d8Ms7gXku5bMy0HFstjeefDhWmxgjjk47A7zdZlABOsLp5ZhdIpf9U56j
   P3X69dgQ0BhllzU9tOD9wGsAKOVB5E6SKKldTLsKqy9OwuhDIhRmI6/sk
   HXE8vn8GyLFMndiCbXetLRHx3yQJpV19r9319qeSEEfZAcHSHVRKp/cPi
   g==;
X-CSE-ConnectionGUID: jDfjzUsWQbS+/tYZMbZoNg==
X-CSE-MsgGUID: nulT+3d/S524YvKFTvcjkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="916136"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="916136"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:38:50 -0800
X-CSE-ConnectionGUID: 9rwoZis+QLqBvyhGchYjXw==
X-CSE-MsgGUID: muAuHK5yQYGeFbW97UYAng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18518236"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 20 Dec 2026 03:38:49 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 4C32B99; Sun, 20 Dec 2026 12:38:48 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v1 1/1] gpiolib: Group back the GPIO lookup table API implementations
Date: Sun, 20 Dec 2026 12:38:46 +0100
Message-ID: <20261220113846.1086404-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

For the unknown reason (probably a fuzzy patch application)
the GPIO lookup table API implementations become separated.
Group them back.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpiolib.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index c89b87a68098..3c15b39df3a3 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -4636,21 +4636,6 @@ int gpiod_set_raw_array_value_cansleep(unsigned int array_size,
 }
 EXPORT_SYMBOL_GPL(gpiod_set_raw_array_value_cansleep);
 
-/**
- * gpiod_add_lookup_tables() - register GPIO device consumers
- * @tables: list of tables of consumers to register
- * @n: number of tables in the list
- */
-void gpiod_add_lookup_tables(struct gpiod_lookup_table **tables, size_t n)
-{
-	unsigned int i;
-
-	guard(mutex)(&gpio_lookup_lock);
-
-	for (i = 0; i < n; i++)
-		list_add_tail(&tables[i]->list, &gpio_lookup_list);
-}
-
 /**
  * gpiod_set_array_value_cansleep() - assign values to an array of GPIOs
  * @array_size: number of elements in the descriptor array / value bitmap
@@ -4687,6 +4672,21 @@ void gpiod_line_state_notify(struct gpio_desc *desc, unsigned long action)
 	raw_notifier_call_chain(&desc->gdev->line_state_notifier, action, desc);
 }
 
+/**
+ * gpiod_add_lookup_tables() - register GPIO device consumers
+ * @tables: list of tables of consumers to register
+ * @n: number of tables in the list
+ */
+void gpiod_add_lookup_tables(struct gpiod_lookup_table **tables, size_t n)
+{
+	unsigned int i;
+
+	guard(mutex)(&gpio_lookup_lock);
+
+	for (i = 0; i < n; i++)
+		list_add_tail(&tables[i]->list, &gpio_lookup_list);
+}
+
 /**
  * gpiod_add_lookup_table() - register GPIO device consumers
  * @table: table of consumers to register
-- 
2.50.1

