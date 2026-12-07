Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650822;
	b=ttDzwzmwiHYCj0o729PTPXhAmstNWuA7659audqzovuDrbkRHZWqqGOF2siCiOcvu3XT
	 9mNh4jXEv2Nd+KvkBL09HSBHpZnNLa4wz48Nuf/vBYILXtq5ZOOmJYnpF4cirnENnF/Fa
	 rQtM4PcgBUgGtovWQ03mjY1BCO0SGHCIN4wcv0PWhigik8Lt9UJTWA8fzu5LAb6pvgw+Q
	 /wH/14I1mYT6Q0Ksii88nzEQCi1JbqFWdBiE7v7974ZytRtDBmoJ8Q7h4ZsI6GdB+cnlP
	 83+1QtIM+14g0Erd6vLNyQRDUQoNtZCnrKtT7NCckO57ZAjABt1P1gAM26zbKZICn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650822;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CAPp+5cyTXkyVSoyFYZIYMH3tje+LlRLlHOk97rOk1k=;
	b=ly1LvpBfD7SM6OTy6QEMFDrMgLeJHIHuJJOtfN7pBEE1TzApICq5AUwl3pP8MJDg5nrA
	 FjHg8jQPwoGCAyPL4Fbi80tuWwMQ3Nl/dn686yZYezUUi2pl0kouOOsah0oNvuNuXlnF2
	 goZiISNnHpl3AOef2ujJuT4JtdBctJmdSdNx9MDwDFypD2L9E7VtgYj4bBD1uhU7VmtSV
	 YdSPQB3KcLx/Kj9FFcSwuaDbA/l13pRJDS7vONBCNGD9kUzy/7B6tIevqnBEzCG3y3a80
	 FJnDfhJo43ePvx7gV7OK/1Z3Vd8Kt9FzguV3CdFlpAF/2YGMQ2AvhZPmUYDJLg59z4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUG2tCxv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DD1CC606A6AF
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 13:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUG2tCxv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F0CBF1F00A11;
	Mon,  7 Dec 2026 13:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650822;
	bh=CAPp+5cyTXkyVSoyFYZIYMH3tje+LlRLlHOk97rOk1k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HUG2tCxvNj9M4lTjs3rrfxcdkmHrb4qPsu9zD8X1ohq0es/nO6eQ+xQDkmLgEkAfN
	 Si442DBocP9lHzy5LVwasgDHXQ2MZIqduDWyJ8RLyVHFyIaKpULGPCitih7tRZ3ana
	 yLgFhMqG5m1K/9sA2scv/R9VEgSeb1ZJ1h0xSOPAJBFqsRBSEMuP+xqu2VMMoqLc0p
	 LzsqKW4eN9wC8Q9JTdOUUuPjf9m1oGibmWgpnitZuaXHowhFr5tfWOTd2K/+9GfG36
	 JInzTYOp3omhjoE+I2Ad33XGiJSkLpoLUMUgjCYXI9fUrLT23avJH13gRyEHZF8JI4
	 ey4Vs30uUoxYA==
Date: Mon, 7 Dec 2026 14:40:18 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Payton Fack <facksweng@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, Vincent Fazio <vfazio@gmail.com>
Subject: Re: [PATCH libgpiod v3 2/2] dbus: add optional D-Bus activation file
 for gpio-manager
Message-ID: <boakwhf7geofupwygzdewd37sz4y325nonnsegvx2mfdckhnuy@gu4jegtijw3s>
References: <20261202-master-v3-0-08bbf2ce59b0@gmail.com>
 <20261202-master-v3-2-08bbf2ce59b0@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-master-v3-2-08bbf2ce59b0@gmail.com>

On Wed, Dec 02, 2026 at 03:06:30PM -0600, Payton Fack wrote:
> Add an io.gpiod1.service D-Bus system-service file whose
> SystemdService= points at gpio-manager.service, which lets dbus-daemon
> start the manager through systemd on demand when a client sends a
> request to io.gpiod1.
> 
> On-demand activation is not wanted on every system, so gate it behind
> a new dbus-activation feature option. It defaults to disabled and
> requires systemd support. When disabled, the activation file is not
> installed.
> 
> Signed-off-by: Payton Fack <facksweng@gmail.com>
> ---

This is still giving me:

$ meson setup ./build/ -Ddbus-activation=auto -Dsystemd=disabled
...

libgpiod 2.4

  Components
    Tools                : YES
    Tests                : YES
    Examples             : NO
    D-Bus                : YES

  Bindings
    C++                  : YES
    C++ tests            : YES
    Python               : NO
    Rust                 : NO
    GLib                 : YES

  Features
    gpioset interactive  : YES
    GObject introspection: YES
    systemd              : NO
    D-Bus activation     : YES
    Profiling            : NO

  User defined options
    dbus-activation      : auto
    systemd              : disabled

So it says dbus activation is YES right under systemd being NO. Also:

$ meson setup ./build/ -Ddbus-activation=auto -Ddbus=disabled
...

libgpiod 2.4

  Components
    Tools                : YES
    Tests                : YES
    Examples             : NO
    D-Bus                : NO

  Bindings
    C++                  : YES
    C++ tests            : YES
    Python               : NO
    Rust                 : NO
    GLib                 : YES

  Features
    gpioset interactive  : YES
    GObject introspection: YES
    systemd              : YES
    D-Bus activation     : YES
    Profiling            : NO

  User defined options
    dbus                 : disabled
    dbus-activation      : auto

Again: D-Bus is NO, and D-Bus activation is YES??

Haven't we discussed it under previous iterations? Please cover all
use-cases, as it is, it's very inconsistent.

Thanks,
Bartosz
