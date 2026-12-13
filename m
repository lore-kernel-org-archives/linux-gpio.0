Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145164;
	b=Z6EczGblKKe5I5q2V9Z4NiC2fyiCH7iFpmdu2ApXxi5ncz/S0zCK//0EHPuMHEFyzUv0
	 AvT23/S8LDzwMW7kXms55dIYXeUZi2sWKlxYgzmFnZYZS68+63QW6oB0GAfD7QkKVqEY8
	 oKNz86XRNGBcO2gFK+HHjxm++0Ju0r++st1b/CasMFva1MU68oj3TXn+EySYDOcVECGDm
	 YXLdTQU8DAybYT76oPoxjJ22se/2XTia6dBGzZTU1rgbGN/6Rr/tnb6THjw925KUOp5Jl
	 Z/AHeD/Ui06ccvOHkpbcVsw9zvOX6s1W19INs3SvtYo1t0voyiizmmP5ABMj//iKSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
	b=GLTODEDlROPj10HtdnzQLe7uQx7ItfwCltq3ugbtM8EAqZ+TzwIqWu0rTES6aOZSwPt+
	 lJZsTMFtNDKW1qP2GvzbUSUHAzcKYc9zoGe4OyREmTJ/AUlz5JZPJTWH+/7KBGW7PpdOn
	 sFQGqEmJfCC6y/NlnHiYVyUUmV7ltp94UyFK0YCi9XeNJ8UUg3jReNO1g61cI47IvqPyC
	 igP3ypslqgFGQp2QaaGE6Ryw6ixEGDclN3is8mMz4H6vW9SKac84QaYs8rlIEuQoqcPpi
	 kLQHOO03FiZp5ShXQb/owLIxsb64bSUeUzMlTd8XCNeH9ezmzV44azFBkww4Ir5yBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sedNfDMI;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF59606A327
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sedNfDMI
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso2947692eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145163; x=1797749963; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
        b=sedNfDMIDnkDUzduyGHlfSrPiwqqEFi9ePxGvdNfU7kUS/cKobzbYNMtoVWKUMQtYt
         2Uh1hMLg86aD5BoQCpZWaezSM1PoleM/mzj/ZHXrtLM3RRPN+JirFUJIiCm6yO6XgG/c
         x0VMc9BjUavtg3OHJs/gYET0+mAwK6/P/chQnsnZRrzLFk4a2KaCU7A1K/onTpN+fAqF
         1lMTdwcSa8TLBjCBTwV8RMXjs6DJV9MzqbjLRyCchc6kLkLJU2IBekKi7r7kFfUbPBiW
         LnKzwraid4Q5UINrIEN6313xtinAX6CUu/GVy1HmARkAmcg17eIe8sj2l0wy1UY2ePy8
         E/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145163; x=1797749963;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
        b=0CBwytmhqbVMwTdsBZwliTNCEggVmY9KhMYpyA5FBGg0iKe+r7svlgCyvGAJDkPkZO
         NutD0Y6yuJql9MsO6ocCLVtuPqDK0ZihzjrSNc966zhyu7HJKqFJL/qXxqjSusTxLubp
         aOdAJLYkc9Cp9C/d2OoOXJmZdOsEc+lkjiMIch37u7pMhS7SjonUbbBAMuoN4hfdznYv
         3fPD3GEtEInBWIgwTNVxzWbR/PFatY9dOYMJHKrAS+FvixFs2IWXx0uHMgoUkgxq4Vcm
         FrfrF+O9R58xCWFBFaV4QpFShGWGhF5Pm8PTz+rw/cP4e9R001jJNthT6S5PAfF2xQfD
         QF2w==
X-Forwarded-Encrypted: i=1; AL+hErEH6faMMdWH5BHPmhuOSVXq0oRzjuT6yldeNaInf45T6osdVp1+wcNiDEdCOvyR5bhUxsqp/TmBV/D0@vger.kernel.org
X-Gm-Message-State: AB4q+uFaDz2F8mFgD+nYE8HjMB7ZjQ9KnISMSLK2j0BWNEhxNiHVwzT/
	qL7hdue7sWYOtzCxY7eZFt1xzHZTCXrMJrl0HNJT/uLidLafiz1MwaqsCwup5g==
X-Gm-Gg: AZFdTZfbyhmicDoLp1OqNfmM16RB7oUjHp8LG7LY37/AaBZk5Wrorl2FZ7RftH+6SOv
	vepR3KHHpfyeU0cxIs3U0sFbCMLIQ9/IJcbGZ/GhPNEz3xWJ0FoK5dveDG1IIY2aWF0CcR8s7Nu
	fMc2trsL0AeDt82u0YbPoTKITh1xxkc9PUzLeaSZLRh3WClTKvi/JGloi+OmsASra1Cl6z3MQRK
	J7zfT4r4JwsCyZJGE3CS3nfSvwxTaAH024GWgPMhLs/ik1/awl0qPj2B7YtXjDjclSxL3gfy9oP
	EwimPUwm2LV1OeNl/cXObHc1uQFVOIVy8iePFKZ441KR9p+bK+rTZqd+ThCGD+J/0q3ych96qpX
	BeZV/d1wrTPaeCln3G2PLoht2feOWcMViBc9AC1Wwo+N+LxfucQWeuajGt3CJSU3HI4zB/PePiM
	4dkew4XIW6045dm7BOk4z98T++3039sPfK5+nHLbUvKY6dhcexwd23nsPsCuhViV4uNZfLMVeZy
	PM6FiGtD2f/SyQWlVkuhEZj59H4MeFTIwH6C5igf57Xvp2/OJIAyplmjk7uhKwuIRsZe8dn0ldx
	kh1Uv4koO2vcqygxmiviAq3uWnLz4YpaaaK1/+lbrvX6DcmAGMqC0pjazzt4jXxoPqPzW487Wqk
	v76SxmY1dOERKasQj3Q==
X-Received: by 2002:a05:7300:7c02:b0:376:b957:c08 with SMTP id 5a478bee46e88-389f636f67dmr3882687eec.9.1797145162537;
        Sat, 12 Dec 2026 22:59:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH v3 0/9] pinctrl: Fix firmware node reference count
 underflows
Date: Sat, 12 Dec 2026 22:59:06 -0800
Message-Id: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADtCHmsC/22OQQ6DIBBFr2JYl0YB0XbVezRdCIJOo2DA0jbGu
 xdsmrjoZpI/+fPeLMgrB8qjc7YgpwJ4sCYGesiQ7BvTKQxtzIjkhBdx4AmMnN2A9dPYVmENL8w
 4Y5xK2lRCo3g4ORXXG/R6+2b/EHcl50RKjR78bN17s4Yi9X4C9k8QCpzjuqxPUrS01IJcurGB4
 SjtiJIgkB2i+PtjIBGhS0mYUJxoXu0R67p+ADfJAeYJAQAA
X-Change-ID: 20261202-pinctrl-fwnode-fix-464463c3a7bf
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Several pinctrl drivers for MFD or auxiliary sub-devices call
device_set_node() or device_set_of_node_from_dev() during probe to
attach a parent or child firmware node onto their registered device.
Doing so mutates dev->fwnode or dev->of_node concurrently with sysfs
readers such as uevent_show() and causes firmware node reference count
underflows, out-of-sync OF/fwnode pointers (as in pinctrl-max7360, which
also risks secondary software node underflows), or premature software
node teardown when platform_device_release() runs. In addition,
pinctrl-da9062 overwrites an MFD_CELL_OF child DT node without dropping
its reference, and pinctrl-cs42l43 drops an OF "pinctrl" child reference
via devres while the device still holds it (causing a double-put and
potential UAF on dynamic OF nodes) while also falling back to the parent
codec OF node when the optional child is absent.

The first three core patches from v1 (adding dt_find_controller(),
avoiding hog re-claiming for sibling devices, and adding the optional
fwnode field to struct pinctrl_desc) have been applied to
pinctrl/devel.

This v3 series rebases the nine driver patches onto pinctrl/devel,
updating all nine affected drivers in drivers/pinctrl/ to pass their
controller or GPIO chip firmware nodes directly via pinctrl_desc.fwnode
and gpio_chip.fwnode, leaving no device_set_node() or
device_set_of_node_from_dev() calls in drivers/pinctrl/. For
pinctrl-cs42l43, restore NULL when an OF parent lacks an optional
"pinctrl" child node, drop the manual fwnode->dev assignment so
gdev->dev manages fw_devlink ownership, and release its firmware node
reference when probe returns instead of via devres.

Dropping pinctrl-cs42l43's probe reference on return relies on the
companion patch "gpiolib: Hold firmware node reference for gpio_device
lifetime" so gdev->dev holds its own reference across device_del() and
for any userspace chardev lifetime (because pinctrl is registered first
in cs42l43, devres teardown keeps the node referenced by pinctrl core
until gpiochip_remove() returns). That gpiolib fix in turn depends on
"driver core: swnode: fix release with shared primary fwnode":
https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Changes in v3:
- Switched as3722, madera, and ep93xx to copy their static const
  pinctrl_desc template into a per-instance descriptor instead of
  mutating shared static state during probe.
- Link to v2: https://patch.msgid.link/20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com

Changes in v2:
- Dropped patches 1-3 (already applied to pinctrl/devel) and rebased
  the nine driver patches onto pinctrl/devel.
- Adjusted pinctrl-max77620 context for .owner = THIS_MODULE while
  switching to a per-instance pinctrl_desc in max77620_pctrl_info.
- Added Fixes tag to pinctrl-max7360.
- Collected Reviewed-by and Acked-by tags on madera, rk805, pef2256,
  cs42l43, and max7360.
- Link to v1: https://patch.msgid.link/20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com

---
Dmitry Torokhov (9):
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

 drivers/pinctrl/cirrus/pinctrl-cs42l43.c     | 36 ++++++++++++----------------
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 10 ++++----
 drivers/pinctrl/cirrus/pinctrl-madera.h      |  3 +++
 drivers/pinctrl/pinctrl-as3722.c             | 13 +++++-----
 drivers/pinctrl/pinctrl-da9062.c             |  3 +--
 drivers/pinctrl/pinctrl-ep93xx.c             | 22 +++++++++--------
 drivers/pinctrl/pinctrl-max7360.c            |  7 +++---
 drivers/pinctrl/pinctrl-max77620.c           | 13 +++++-----
 drivers/pinctrl/pinctrl-pef2256.c            |  4 ++--
 drivers/pinctrl/pinctrl-rk805.c              |  4 ++--
 10 files changed, 57 insertions(+), 58 deletions(-)
---
base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

