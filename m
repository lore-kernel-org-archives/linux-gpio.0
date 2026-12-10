Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938017;
	b=IL5vvqyEur4Ewo7DkrYYykuLYxydDQjAAMOWSv0SPR/4hFnXVO7L2QYiDJF/gmKylCqJ
	 LO3lXBMAUGojK4W/0BPtNsCIy6WJ+wBW+DzsHT2qX2XH21p9aNL5FaDiwY2ZQurwyOTsy
	 AJHj90/jwVc/25EOhcpe0lV5S0cU56zSMRLwwYfE8HAptpGnSpJ2OQkmiIe/NQceOhIf2
	 iFrut0ghXkGrr773zztsJ/fmyDtTNJReqJVUzu0QqxlXLzdjeFwIaeufqvqArFrrDjy7U
	 vU/Un7KYbJlFW9yE/LxIYAtKe8cbrDrWhUzBVKk9SOwuv5kfbfl9pWShVSByWl2Atzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938017;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zB1fASVN7KTQIL0UkzJlcPLnO7cwXkaRptR3r2dwYDw=;
	b=fMhh6cc/73Z5cSn308pK/toamLo+Lrtwc0ghKD15uGS/8UdPQ/S736fSo/22qKb1YoqP
	 HBamQRY/WeHIhmp5srRw/SnxbTQ3/w3dDzkfa2wsNlL104/WhGBS8lCb9/GBI0s/G77Y8
	 je/izpj1T5olCsFyobxVBcnsloVdOp6gMAYeKtTpPtFBXJunOaMvfV3IWhMY7A9BJPF0z
	 VwSE98/yf64DYRXPgGVH/rNmBPcOtAyQwDNWEjC8hM9zIUtUNlDVmqwfRNoblhj0C0+tU
	 fkczpk44GXcJATgcH9FCJl+u5BN6V955KVCBgidqr+08JEfS6JLxsuxQuKWV3RMCLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvOrvNL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B90606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvOrvNL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4652E1F00A04
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938017;
	bh=zB1fASVN7KTQIL0UkzJlcPLnO7cwXkaRptR3r2dwYDw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dvOrvNL3kWbz+quHoofNB/T9fD//e/ocKKtcvvox5ck2bFfv6dNV73na4+pausEzu
	 Clarkb1p6ZAGv2gOZiemUKOnY5fGxhDGotnO+uxNheHwuMOJ9ALLMkDDuVnUJTE4jC
	 jcz4IFNNUMN4k1hHKJ8rmcSNxfl0x4JsCO3EH12tS0a2Btlref8F8+4VLVYiwmeIJW
	 jX/SWBJlFbo4frVfm69QubyUAj4miZXmZW+jLhlGGAJgQjajh2VwAnDBcB3GdIjn0J
	 RSwOJb9A+9UeYhe2RDLeperVJW6QlkJCUrdo6ED+udfRu25Nu3oFRUbLSN5QfbsH+i
	 PtHQLmD9e7ldw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so138135e87.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:26:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHijbR8A0ZsdKZlVHFkhbJYQz1t2DI8YDHQE/f3NOvCWBJ/c0prohQxr2kJoLHpeDuMVxeq1aC/hwtf@vger.kernel.org
X-Gm-Message-State: AB4q+uGLa7ZhxiQs5xL6nPCewB/ydNLaIzk8dyaCwAXHvwqT5akj9m+9
	lojXW0sFZaEtmZGii9gW8jq6r5pYc/i8dODx+LjIjHL0uIfAiOtD4lta9JlFJGptqhs6VNjnCVI
	aorl4c991bN20P2W+6eUl37zVIwJ9ajg=
X-Received: by 2002:a05:6512:118c:b0:5c3:9b76:e3b3 with SMTP id
 2adb3069b0e04-5c5055a4c1fmr95101e87.67.1796938016045; Thu, 10 Dec 2026
 13:26:56 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-6-lee@kernel.org>
In-Reply-To: <20261208143729.732005-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:26:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
X-Gm-Features: Aa3M54qlL6rOD8BPH5ZsmJ3IYGRjqXlpOmBGA97pAa8MG2DtOMke_6Mxq0nAEQM
Message-ID: <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

thanks for your patch!

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> gpiod_set_array_value_complex() passes the caller's value_bitmap
> directly to gpiochip_set_multiple() whenever array_size <=3D
> array_info->size.  When the GPIO chip spans more unsigned long words
> than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
> BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
> read past the end of value_bitmap.
>
> Require BITS_TO_LONGS(array_info->gdev->ngpio) <=3D
> BITS_TO_LONGS(array_size) before taking the fastpath, mirroring the
> corresponding check in the get fastpath.
>
> Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set =
array")
> Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0=
725
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
(...)


>         if (array_info && array_info->desc =3D=3D desc_array &&
>             array_size <=3D array_info->size &&
> -           (void *)array_info =3D=3D desc_array + array_info->size) {
> +           (void *)array_info =3D=3D desc_array + array_info->size &&
> +           BITS_TO_LONGS(array_info->gdev->ngpio) <=3D BITS_TO_LONGS(arr=
ay_size)) {
>                 if (!can_sleep)
>                         WARN_ON(array_info->gdev->can_sleep);

This expression gives me the creeps, I would actually create a static
helper that
sift through the negative conditions (reversed from the positive
conditions above) like this:

bool array_info_valid(array_info)
{
    if (!array_info)
       return false;
    if (array_info->desc !=3D desc_array)
        return false;
    if (array_size > array_info->size)
        return false;
    if ((void *)array_info !=3D desc_array + array_info->size)
        return false;
    if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
        return false;

    return true;
}

Then the code above becomes:

if (array_info_valid(array_info)) {
    if (!can_sleep)...

You get the picture.

Something tells me this is easier to read and maintain.

Could you fix it like this?

Yours,
Linus Walleij
