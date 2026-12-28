Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455650;
	b=Xcns1IesIlf7dqGfzU2MHmP+T4FznIfjIkcTXsKpsdvs8DDJETZmQpvId6oHQhBdwa3X
	 cx+KuvNYsC1dmTbpn35mF5nvrA3fbnbcASlGnjwsNHg7yetzyOgtI8DkD39kXBPEbHTQ/
	 yOC/ZdcWrqC0xNGDHAskckZp/E+zzw5NhMHZky+y0TnKgjd3L0zVcoLAJIDT1guy8Nb1o
	 xs07cTLKz24znl0WgVosBVmb+5a8/j4HFBKeqbYn0aydcaINuM9z4/jQ6DQmCxSxRKZYJ
	 /qWibq+dvWsinvbHzgR1OqOtHdRsbQAKLrSj1UTNSedpuOQdMdoHsHGjFHDkwdxY/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ZZfs+bv69GIVUWDpOQbMrEMkjBbTxjFGnJdgpZsfjI=;
	b=n85buunQ1AIS5E2uB0hs7HhlxuVzm2nGPshdBxmQKGZ/TAEj2JnMUlxT2n5KWDJRdMW7
	 l6foMnWI6fmXy08Ag9AnUJKpEp9kyao0oxRuubCZ8yY/gRo8LIirQt9rqe+TPTx7MS882
	 GRj7eBLOThXU/2nqkCIl/ZZUY7HN4xTv7dSMkU3HccqPFhLVIx3eZkbb7m/gzxZypgnLX
	 YClV1/s2BXYf5SO464z/FveFHhAgkZb/2HvqZ1jR7vFG6sCiuqEbGragVcQvDQ5lQW0rz
	 DrnNbEplbpjbVsQmVT3mb+vvVxJwgYI0BU9hdxJDVJbgwB/Rwiicy2MwS4FGGE/rF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMzzxFsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF34606A684
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 11:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMzzxFsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1491F000E8;
	Mon, 28 Dec 2026 11:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455650;
	bh=2ZZfs+bv69GIVUWDpOQbMrEMkjBbTxjFGnJdgpZsfjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MMzzxFsC+y7uaSyL56MhsVxbuNgZFZWqxHPJbIV7vpKI+D8YCf4Walv1xT5n/QXAh
	 4oBExp9Qqzh+Q49ishojBHQeSNvPVjEyrTzacsmnxWRncayMmdS38AWTvW18jk8v+t
	 M0reOW9SVagK1BriaPesZu8ksEoELlQ0iMuhUddfQB/XaqqjNHJxUwUt40KaVRnFpU
	 DZOsBP0fIr6uyRVxX+n/zNeJfi+e4S+opmPrMaqKNPdL7/PgqxAY5A28NXftllGMho
	 hbdrk0vR/eGvNKzTF/Yigr8S3T20mctVqilJm5zvMdhNV+NyXW7j6Ziycq+cTqLDjM
	 O7BoAZ92K8e9w==
Message-ID: <sashiko-outbox-290253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] selftests/gpio: skip when gpio-mockup is not
 available
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261228105409.3799780-1-eva.kurchatova@virtuozzo.com>
References: <20261228105409.3799780-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:00:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/gpio: prerequisite() fails to skip built-in
  CONFIG_GPIO_MOCKUP=3Dy
- [Low] selftests/gpio: prerequisite() checks hyphenated
  /sys/module/gpio-mockup
- [Low] selftests/gpio: commit message quotes impossible ls error and
  wrong sysfs path
--

commit 428ab435217561f07b6d5809d1b3d363d2666793
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

selftests/gpio: skip when gpio-mockup is not available

This patch adds a check in prerequisite() to skip gpio-mockup.sh when
the gpio-mockup driver is not found via modinfo or /sys/module/.

>   # ls: cannot access '/sys/kernel/debug/gpio-mockup': No such file
>   # GPIO gpio-mockup test FAIL
>
> Skip unless the driver is a module modinfo can find, or is loaded or
> built in as /sys/module/gpio-mockup reports.

[Severity: Low]
Is this commit message accurate about the failure mode and sysfs path?

Neither gpio-mockup.sh nor gpio-mockup-sysfs.sh runs ls; insmod_test()
uses find on debugfs, and when the module is absent the script fails
earlier in remove_module() before touching debugfs.

The second paragraph also names /sys/module/gpio-mockup instead of the
kernel's underscored /sys/module/gpio_mockup, and states that a built-in
driver is supported even though gpio-mockup.sh requires a loadable
module.

> diff --git a/tools/testing/selftests/gpio/gpio-mockup.sh b/tools/testing/=
selftests/gpio/gpio-mockup.sh
> index fc2dd4c24d069..b13ccecd4a716 100755
> --- a/tools/testing/selftests/gpio/gpio-mockup.sh
> +++ b/tools/testing/selftests/gpio/gpio-mockup.sh
> @@ -51,6 +51,9 @@ prerequisite()
>  	DEBUGFS=3D$(grep -w debugfs /proc/mounts | cut -f2 -d' ')
>  	[ -d "$DEBUGFS" ] || skip "debugfs is not mounted"
> =20
> +	modinfo $module >/dev/null 2>&1 || [ -d /sys/module/$module ] ||
> +		skip "$module module is not available"
> +
>  	GPIO_DEBUGFS=3D$DEBUGFS/$module
>  }

[Severity: Low]
Can [ -d /sys/module/$module ] ever succeed when module is "gpio-mockup"?

Kbuild and modpost normalize hyphens to underscores, so the kernel
creates /sys/module/gpio_mockup rather than /sys/module/gpio-mockup.
The fallback check always fails, causing spurious skips when modinfo
cannot resolve a module loaded via insmod.

[Severity: Medium]
Should prerequisite() skip when CONFIG_GPIO_MOCKUP=3Dy is built in?

gpio_mockup_ranges is a read-only (0400) module parameter evaluated only
at init, so gpio-mockup.sh has to unload and reload the module in
remove_module() and insmod_test().

On a CONFIG_GPIO_MOCKUP=3Dy kernel, modinfo exits 0 via modules.builtin
(and /sys/module/gpio_mockup also exists), so prerequisite() passes and
the script fails in remove_module() instead of skipping.

Checking that modinfo does not report a builtin module, as
check_netconsole_module() does in lib_netcons.sh, would skip cleanly on
built-in kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228105409.3799=
780-1-eva.kurchatova@virtuozzo.com?part=3D1
