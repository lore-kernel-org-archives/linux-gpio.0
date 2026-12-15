Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340650;
	b=NZcT/qZkJuZvw8dTmdvp/DGycFcTqfoZrDFqDEDeTrv/SG23segTm/sQAWlrfQau/mol
	 fYl9FGXV/QaTwimIB/06rsjXJtCDLjsxG4tpA7lWBv7EpL+xEGvRRPLcAvvIsYlaLWFqA
	 ivirzYdaqbTkVvIxkTI+HZW24Cc21l++4DayNbd0G1gKzOoj8tQFnKoMe3q+Cx2IedvX5
	 nw05t7HcKHzRYUJLEdJVvNt601n16726rCrNkhO3lqPNgPZOgXYft4MqebM0j5MUv1+qB
	 d/Dekrza/0Q78MBj3d/xXd7JKxMr/CC3xlTqruUtwu7jb6Ji5IPx0yJ8wBwzxSsM5AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340650;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jICXHSYV4TlFEpsWq3UNa57shg1ZBCt8R6CRDM25YMs=;
	b=3gJ+flaL/OospZQiUKwf7nEfncQlfi5TEL5dumTWLc2LFsZ/yb2vamaMwZHePyRefWgD
	 jcmpircsIztjo6PbeGaGJKODxW3L3kBuybIE1ajlBlaX3unVuKwy1Yc9G2LTemq+gnAZc
	 9LYUuMG0lwlVB26adH9D4EFQpvuNKKSSnzNkLahtO3/zd/7Hu3wrxdLwxqGhdKfqhlFyt
	 S4W27P1K5G29Y19Drn49V7OS0W6thTCCDyQA9j24pIvxhz7z2CTL+cfHrWF2EE0ofQU6l
	 ovma9AjdEowX36liEvBBlhYNCzQ7tti4YvuPj5YcjKmiz098c8r/cbR+g8vAZ0RhNWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HkGtki/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1BA606A31D;
	Tue, 15 Dec 2026 13:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkGtki/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7D71F00936;
	Tue, 15 Dec 2026 13:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340650;
	bh=jICXHSYV4TlFEpsWq3UNa57shg1ZBCt8R6CRDM25YMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HkGtki/BjcIjefIIf05fOJccvjqW02uwbvI4J2jHktoUoKdIxfwbdylLvlLByI+FO
	 aeZOhfB3oUfJh0Kxovn4flDRdp6/pIsX7obSTFCXpzPAEbxi5J1MfkXFtqC5I8fdEx
	 Volne2M3C2HZNLWaojU2HzhaBlOv5uEUdfJk+Ua6qpa6C/9butcn1td2gOVfXlfapd
	 5fst/qAAJKe141Rvk9S9YzlgBW/I5A8XIDYpuEL6cj5qRQZEt5OX5T3UuPnD/Mn9ZB
	 mOPkznjsSwJzeJMDZ1yuOiiv4yVDo1WN1Uc4LUjWhSZ12g6y8jHaguFY+dD6mqqwGt
	 rfmcJRTTrOwng==
Date: Tue, 15 Dec 2026 20:57:03 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
Message-ID: <ayE5H-CRIfVhO5EL@xhacker>
References: <20261214151840.16672-1-jszhang@kernel.org>
 <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>

On Tue, Dec 15, 2026 at 11:18:52AM +0100, Linus Walleij wrote:
> Hi Jisheng,

Hi Linus,

> 
> patch set looks good to me now, I will ignore the Sashiko
> ramblings because they seem fringe. (You can address them in
> new patch series if you want.)

I have cooked a v4 version to address the Sashiko reported issues
and will send it out soon.

> 
> On Mon, Dec 14, 2026 at 4:39 PM Jisheng Zhang <jszhang@kernel.org> wrote:
> 
> > This series adds Synaptics SL2610 pinctrl support. It is a subset of
> > the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".
> 
> 1. Are all device tree bindings for this hardware in place?

device tree bindings has been sent out[1], but hasn't got Ack from
DT maintainers. But it was modified according to Conor's suggestion:
let the the "gbl" node export pinctrl/reset/clk devices with
MFD_CELL_NAME().

Since the pinctrl devices are exported with MFD_CELL_NAME, so
I think the "compatbile" string etc. in dt-binding won't affect
the reset/pinctrl/clk drivers, unless DT mainatainers object the
MFD_CELL_NAME idea, but it's impossible IMHO, since it's suggested
by DT maintainers.

Ref:
[1] https://lore.kernel.org/linux-arm-kernel/20261204140732.31223-6-jszhang@kernel.org/

> 
> 2. Can you show me an example of a device tree using this
> pin control stuff?

Here are they.

    syscon@e5025000 {
        compatible = "syna,sl2610-mcu-syscon", "syscon";
        reg = <0xe5025000 0x1000>;
        #clock-cells = <1>;
        #reset-cells = <1>;
        clocks = <&osc>;

        i2c0-pmux {
            function = "tw0";
            groups = "SM_GPIO12", "SM_GPIO13";
        };
    };

    syscon@f7e10000 {
        compatible = "syna,sl2610-soc-syscon", "syscon";
        reg = <0xf7e10000 0x10000>;
        #clock-cells = <1>;
        #reset-cells = <1>;
        clocks = <&osc>;

        i2c2-pmux {
            function = "tw2";
            groups = "GPIO23", "GPIO24";
            bias-pull-up;
        };

        i2c3-pmux {
            function = "tw3";
            groups = "GPIO27", "GPIO28";
            bias-pull-up = <1>;
        };
    };
