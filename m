Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894266;
	b=4SWAQCBoCwB7iCA2P7q81yaWAIs81ME1SpM7heqnAYY+wGylR7ZQWK1UPnYQtqU1+Qvp
	 lXgSZdLZrhpgfnD2gGZKULnz7MrlzeuCCdfWU1C/DvfU6Y5nUX26i5YDJqmg/NDGwv8UJ
	 vnuvqZn2esRzu9oxMbM25gtWw9hucBkYwaxDzXdsBRF4I9hVjCrA9UR4HOYueweVomT1K
	 YT4rJGYmRQCvQtsHYcZtwc63seCkJ6W1HXJUaQyz2Sy3VoD0M5qNoJuTi403GiO8ap0Ta
	 SlECttXKYoTF+jBt/dOTHmaml4qfHO+MVyXKegsz71fa5R+I2lLHqPVhFWjkU9fqWNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
	b=M0r4Jv0tyxrRfXKkmTLx+tYR75mkgdQGRb8oK/2NmSZu/D2gXepXaQrZSjeBAmo16Gue
	 cY8HN8CNAY+8zZQt5mEQRdBKRiNN6Y/ot4sGIpCtYzLFHGijMuelREbDwkdn3F7FBAiyH
	 VplF94a3LSpv+BmTyM/u3tTF/PInNILoQlilVIGw+bm2w9qLM91exLbkW/S47aID+QH06
	 kVMWK2grpu6yUxLefIpQi/GUV8OdgFR37q6S/kFLn9Gf9DAoEYV4MDPczp1UzlYkvKTmn
	 B17C8urKcqOP2vj+TFBcYHZLzahpak7mj/OgkT1VHgflk2UGs39Th2gH8n8YsWNAAzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE756606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE756606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a254a724so629711d50.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:17:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894265; cv=none;
        d=google.com; s=arc-20260327;
        b=pg51ylFaX4/cqpmd8vQGW2WYjYIlNL53ji/xhWn6qgM5pc043dscJTN8NH1UpQDTac
         Nj6119YVRsYOYBOSRUjuaLU0znmhdTR65wjcN1FylyTCIN6Vc7wzfWS2TT+wxiNwRNpx
         WUciL6VMTXzhMGsNdwbxqTNBYCFB8PgBgPgWHIgrr91Okj7G2CXuX5szSX4EjzFixMKt
         oRYQDgDNX/ZUqUb2Zic+IzBYB/6chIKn8jv1u8TQ0ZFUaZzW3/q7AK13GVIT7b4jt5+a
         HHgUAZwhpb0n0EUEFB4b6Ce0bZqV7NEaUrA0aprhiB3VV+Zbw1y+nnQ/rdcFW3t5sRtV
         AsVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        fh=wPfudoiQU4eEns+r2aC5MJXWW8VQErNUX2EL96nXi70=;
        b=PqfqANQtkxGzKGznuVIlcO0oXT5ttibFzF4I1QXCIzcjfoTcujgJIeLVjVQb59d1fm
         n4xn+Fzr6XNzDHgZPuNN+J/HRRk647HJnMg3m+kqYPQdrNt+UKpoBRPCmJNyE/XvUbKm
         ThSiLu8jFgSxJgFpd6UHm5iUzyShMMQOtM3HeSdrvmKewzncjRY40EGu80XPwKGmSfOY
         IAoExOuVwA7igWY6j3dRQhKE+3+1BSA8Iaa8Qg9TxCNXJPSW4LJpNoFeXnXuS9HCiRxU
         SpHz6q+uV7ZHy/kb/iXdnJc2W/jjoia4kdVimZB5JfH5X01IHPYVrX0ceNTrt7pPix6L
         RNig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894265; x=1797499065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=ukl+sVA5IwM06tmYVWfp88QkpgSUrwbH5FbguyDYjGd3kSD+rRcLl9t/FlLMG9JOxB
         WvFAT/sAKW0p7anZ+cmAC9BRNEPau4C44aHmhAZJn1711SeFJ8bf/ZjM0i8pXI83CB5X
         rvnhsAdCzD6tjwDimWOarweZBTaJhkO4CcSHqtao3zKlmr815P0VCtiscW+JYNlWGcUm
         D/+GnW0cAXTAwrlnKJ1ftKT4sDVUcPjHmKIOkgAF0oWb3nwka+2fBrflCf33/XDFNmlA
         ZRdubDVqSnwrJS+IzSniCNROXlXbEeTgNvxxwggB3i+olsTc8KfxKCgzjyLG/87YF9hk
         mIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894265; x=1797499065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=0cuZKRN68FcfQSDdpuT8kV7d0RS/UH0EZ/YztTJalAko8B6ToHnQsEhPpu7g5mKKKO
         mUbhr/+eLiDJomTw46kuVyDhpJz3R0twuvkOhJdG9S3beOj9J6K/Ppi2/7xzGz55IOEk
         pLdRgrygKTOaSuYdk0vgtABXszdHFd+YIGz7B7ml7PnDdGG43H7TBZIDLCUVJvNruDOv
         E/0JDHyRujF9gmJejrDIm7TBW6OTS4+Ks/TLUn5dokTL8qO9jIqECZb2gqxZV/NOqNhj
         o21XwMpQ6k7JrdPCojvaVInyTNMYRWBVdEhWGXUbl2kn/kAsZuigJ6EPbQsqI7UlPOP9
         7QJg==
X-Forwarded-Encrypted: i=1; AL+hErGa1+LVxrZFSiRMyE84TjnKfnrQe/ey4/4o51QipItC6gRFdX8TQpNzrU8t91dOVnHX9j9ERe8oML1n@vger.kernel.org
X-Gm-Message-State: APuU4Z9t2sMpdmf4xD1tBi2/dtEGlLDPOD9n/4BNW28zrIUpmuvFGT6/
	iWgaYgua9PGFmFngjpX4dhFesgw7V1OKeoeLlYsGupmGdQ2sxCS3Ofvwunu6X5mu9o0+LGP3hQn
	VmtJCUDRHhCckbzwZzdD+uTalGFbVgMA=
X-Gm-Gg: AZFdTZdamQBqmuCtDVhbEf4RnpduBhPLr46vbMYnQiYkSlt8jMTDFRH4Y3tJRtKhah3
	dct3Uf+DdtXe6UMyge2Cf1jKXi49JeZSAzobSEBPTw9VE4Pt2A9w6pAMJlPszCiPoKuHuoaptVf
	tmO5XDEGbuiRl41PYs0gAJZ2iaHFqQnsRju2+tWAQENG1mPyukK6yyersDszGFRZ45cs44SJRS1
	EcTsSO9mrFarplYP9DWAOHgN/jbUh86POhlP2p16koqiFBiKG6QH0aZUAMRSOUNil3UzZEpJwA7
	wrAb3ocS5fE+PS6/rD1EOAeMH38ooaNm5iwVWtyd82SQv8px69FiF+1QatW09PmcpWqQ1VKvgNq
	tfjKCtqeaZh1H54bkrpH8c+n+2TK9N+ixCDPe
X-Received: by 2002:a05:690e:4188:b0:67e:98f7:212 with SMTP id
 956f58d0204a3-6802db33410mr2317430d50.64.1796894264837; Thu, 10 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025131.3401706-1-l1za0.sec@gmail.com> <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
In-Reply-To: <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
From: Li Zao <l1za0.sec@gmail.com>
Date: Thu, 10 Dec 2026 17:17:32 +0800
X-Gm-Features: Aa3M54odccZiMc8nB1yjWUmT-Gf-s7MSH8Z0zrw-Cfm4xmDw16Ks47MQxvBWnKE
Message-ID: <CAAwbnpc9HbX9uh8AVpnBg44ARwavfEqeGpwfxMmF1pKsz2p=pQ@mail.gmail.com>
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:30=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
> As per my b4 response: I already applied it. When resending: either bump
> the patch version and include the changelog or use the [PATCH RESEND]
> tag.
>
> Thanks,
> Bartosz

Thanks for the clarification. I'll keep that in mind for future resends.

Best regards,
Haocheng
