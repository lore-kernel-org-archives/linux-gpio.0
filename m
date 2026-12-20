Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761671;
	b=B/0lvuQdpAdZXdhQWC8ahotesqNMKc+8sknZEa0oNC9IMKeGCgEywmRz7mktuX4q3XrW
	 XGMBcOBB9bMWIjP8XVkwVCpG4hxWshraWkRxKBd3JMctxE1g+/1AJ+8/L2schplxJanla
	 26EGD4/EmoaCsSmLh36vasB6RckE+me/UdRRMJOr3chU2H3fVne1QcW7VLfr9kfX465zH
	 hwsTa33gxFPwEh79BGtH+k802L/JduiWXcJjeIE6f34uzDJdK6hpRGNo+utZNu5xNsTfd
	 kty5oKqrgRtfwK35tBzd24myC3eQ+bYHz8rGInCq5QHhNjOmGHvrvXoXVAzK+5XUFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
	b=ShO/T3rBo6jyaT6jLXxmvn9+L1+hh1x2GXdPS6QR+2aZBNQaryNdOedAfksTHJY0sXj9
	 W33Dkh8+W4S1fbOkNk9OqZ17K96h5FvzkrHCJibcmrU8MFoXrjBxd5KGg2OegiCN/Fc2k
	 0yrm/Z7wFgZ4islJT+nUmkj5cCpvdKfyUTsOHs2Kc042IeltJhdVARRENbtIxJYenB83V
	 /EF5fMAcFrM0B6nZK7T4t9K2BqwPCGTkC/Mt00wybctF9yky5MJoksatKiSMQe7b7wEH2
	 CBagmDuwZoZx+CQPnmDyDXYjA/P1ynpPA4Yy25vNpxqoklBTHKb8ZdNYpzuAuQktLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOvbPB3t;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35CA606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOvbPB3t
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so14963885ad.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761670; x=1798366470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=mOvbPB3t1Ib0echoEPmRz0GiaNJ6ZU/6zHiNXz0eOU60ZT/1qwHJKgNq6FIzO07Zag
         NrU5fJpzUcsDqOfctMVej/yMXw5ZZOJze2PWMmlIM/vwTlMm69DJCzf/4oz6FWQ7eagc
         xnm2bSl/3+od9z2H4i+++u9CsMRWeTXXod6xUSw7Wwu1ddF6tVMA+emUOrwdgvQIYE/2
         ZuXDpvC0M8FhfVBPqp9rygfZo4gmUCwoTGpjvhSaVfp107SKXa5DEgLKRmQ9bNC4oiIk
         f1YGhD/Xlq74DlH/lTkX4haPRuP8Cjjhfs6F2gcSdnt6ageZXLCesaTFqx3ojGe2c/+p
         8nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761670; x=1798366470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=xT93b5dDedjdqSyG9BqKK6V1//Mz/CceV4dpK6XPwfc6EHoY05pOoXc7qtLNRbeb85
         1+H1OzcnPmse1YGeMO4l7MTGdRGblDklkqvucATrB2VSp6tZ6j4x+04AGMtLwcD7tJvk
         +DofIupdvhBDA/LK9Us9DygxLNOjUk0TvQPVaf/ukZrBUbj8chOuBdnb2QcHXpHPn5o7
         7B7BrbYKlO1lSW7+RNCp4Ky1NyrocQtm11Q1IbOWUcPmXvnpqQQHLgqB0cz3d0Zxc4hL
         B2NmERDYaeBAlVBQfXgkHTX8K0t1MTtpehWLT/fVRO2ne4mWadAepee+ZVHg7O29/RKN
         07MQ==
X-Forwarded-Encrypted: i=1; AL+hErEFkiUhwBdk9Dv5UlqP3XKBoM9XUMux9YX2jRJel4gu+8oYOMaiOUg1TxnifJOCgUcV3To58F3wOU0N@vger.kernel.org
X-Gm-Message-State: AB4q+uHkfKzoStQdmBLIh9JU80XLSQlWnBG4rX99Ore8Nd/kOiSF2CKI
	+gA8c/+wzSzsR1A1NUwS73UgYzHRUrW7zKPZPpf1Qz+K17H36bCzmARy
X-Gm-Gg: AZFdTZf5QLpI1gzwisQImrku3qjuY0bbX1Bgn95XnLHus+R0JItuCiidbPvL+IisPq0
	ceb0re4foYC/8OSATA86PSu6iWSX1yuCgkxWajMKrowWggDlMBfiMCmxIAZN6oUBKjCpWGaG3ko
	Zud/LZ9/KXcIOzDuGJQ1Vt/3A2V6oH/XvChMF9/leV0v6unsSBqX+hyqwrMh2u1eQWGnRjCmPhj
	CS26oFEBj9lg7rsih2TSXDiSXzOEhnEurHCvi5n4T6gh2F1U6qc1UlMWewKhZwTaqdn2CuFYc0y
	pnSnJWg7XLNFKD5L1zz7BSwC65hw5XuEesp6gbKqhevc+THC2NSQ1kKAsqp5M+B0vljffUDxB+s
	AoVy2EnH1efGYHVHZplq9gQVIoEsK7uHVxpxaXRuvb4EtkWxW3SoW/FY0rzBjZHEHaScSc0cJHs
	q7lZWvF9LBPuMJBwcwqluIWXHhcYu99UFPgxrQ0E/dXp7s6WzzjHmOR7basVCSJMkW1h1r2NUmC
	YWuvfUmuS1ebVokBGcI2uX1kpBRs4GcW+qiGLCjUmNJ3v5rAMWw9t9Nrl0rUnLQkg9dGrQazFWD
	isIhM7KRLDHkWs8jkHUypUuBUluaoHrY
X-Received: by 2002:a17:902:fc47:b0:2f5:a1ce:67fd with SMTP id d9443c01a7336-2f5a1ce684bmr18314725ad.30.1797761670238;
        Sun, 20 Dec 2026 02:14:30 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:29 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
Date: Sun, 20 Dec 2026 18:14:02 +0800
Message-ID: <20261220101410.70485-2-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

struct software_node_ref_args stores the argument count in ref->nargs,
but software_node_get_reference_args() ignores ref->nargs and always
uses the caller-supplied nargs when nargs_prop is NULL.

This prevents callers such as gpiolib-swnode from distinguishing
references with different argument counts, such as 2-cell (offset,
flags) and 3-cell (bank, offset, flags) GPIO references, without
querying a provider property like "#gpio-cells".

When nargs_prop is NULL and nargs is 0, use ref->nargs in
software_node_get_reference_args(). Existing callers passing a non-zero
nargs or referencing zero-argument entries keep their current behavior.
Add a KUnit check in property-entry-test.c.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/base/swnode.c                   | 2 ++
 drivers/base/test/property-entry-test.c | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index cf495e67f0..99281e2d34 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
 			return error;
 
 		nargs = nargs_prop_val;
+	} else if (!nargs) {
+		nargs = ref->nargs;
 	}
 
 	if (nargs > NR_FWNODE_REFERENCE_ARGS)
diff --git a/drivers/base/test/property-entry-test.c b/drivers/base/test/property-entry-test.c
index 89cdfc2f84..fcf01a4fb3 100644
--- a/drivers/base/test/property-entry-test.c
+++ b/drivers/base/test/property-entry-test.c
@@ -451,6 +451,15 @@ static void pe_test_reference(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ref.nargs, 1U);
 	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
 
+	/* passing nargs = 0 returns the stored argument count */
+	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
+						   0, 0, &ref);
+	KUNIT_ASSERT_EQ(test, error, 0);
+	KUNIT_EXPECT_PTR_EQ(test, to_software_node(ref.fwnode), &node2);
+	KUNIT_EXPECT_EQ(test, ref.nargs, 2U);
+	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
+	KUNIT_EXPECT_EQ(test, ref.args[1], 2LLU);
+
 	/* asking for more args, padded with zero data */
 	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
 						   3, 0, &ref);
-- 
2.56.1

