Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581006;
	b=mJYcRKmWSaY0HHyNNhs8mznLTnWADYnDDPKJNsIU5CwgrczMvRKYDVbsH7gBgNn3mVLq
	 n4XHftY3Nbpm7sQVXVurwTypXUvSvL6Mrr2TSbQUkhagGA7fvz5O35NAIrg+EQh58QSfW
	 BNu8K3KOaWzNNJ7o3EpJqc5QXB3F/dbr3d2b2FA2z7Y+H7QbPuKzz6g0HL8BQHroJNc/z
	 +0OrKzfE2rUF313YbmiaG7gpCQokJCEOp8YnoTLKi7+K23tKiTVWuxY2P6YJnqowGZKcz
	 GNo/Hqd1TXcvohYLbLFmxNHV7T2lc3+92JsI6ozoVb4y+icibUE4Bgcj9I71y4OuYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VndCB33OAzPTxiGJ38ue7Ad2kwdBUjmuQveuErBkNV8=;
	b=WJnrm62aiUekp9WVhzyzhwHgFog3/srFuO7KIqHQfCr490YIcQNlM2I+3mg1Jm+zieho
	 FgX+uW9v9GL8ikOiK+1Q9ePKYRaSIHuLAtpjgqeReXz3FmO2qmgioaUKZgNgrGv7mJBTx
	 A29742g0aYttqsUnZhuy6kO5nbuP+Q8C74gEdFtmjQSowqHwWSa74HEKEle/QlcKJaKgt
	 iHzVXYfyglqFEUPxUctM1BR95Tlv9cde6q/KpA3kjKC4OD166H+m0pD9tZj/RxgY/sv+L
	 HIqdrUNzx5psKvZZUuRIotwgsmb5eTI0SGiYZUrxdDd3OBJKLoLVrZqD78oMfDloURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F5CsjYd6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdicU3uq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA83A606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA83A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F5CsjYd6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdicU3uq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QePp3767983
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:03:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VndCB33OAzPTxiGJ38ue7Ad2kwdBUjmuQveuErBkNV8=; b=F5CsjYd67/iWF4sq
	Bsdkb46BDR3z0iNba6JQNxOitaa2QE2m2mgtO6qHes4sByoqmmfw/czGqRBlb3Sz
	/S0CvNZ7Y2tj0Q1y2gGQTROPAxGhR12eBmyaIY8ZCPVj+Zjugvxt2rNqiv9rkaO2
	cgTPRNO2mDH9mW60Y1y/7BMrlzHUWKHDhbsWle1JK3K9fvEBu+y/aCtnQU143zjS
	vpcCdK/UaiBHzxrFtEf1ynb+X3jfOYhjw9oQc6smMPD9eLEA9+yHoeXHu4ZcVTm7
	qQTGEHa23Wr1XD4OEvJmwZzN0yW1iPh1rmpNTFq6F1/7HMBGLoeE25jjm84tqocs
	aUUH+w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90uq15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:03:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so346868085a.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 00:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797581002; x=1798185802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VndCB33OAzPTxiGJ38ue7Ad2kwdBUjmuQveuErBkNV8=;
        b=TdicU3uq8wrspGXMJdpps+ELy6LDgr7zJ5cJVZNvIDH7R2XKZ0nEthpj4TOuZOkbDW
         oFeSdAKQ/I7FR6ehtSBjSXEIPLZKmM77wZ+M7G2Kg1nIouoG8HeRDxxVsyMIDacpx051
         H8rUh4kTbti4/0lwaKYajBn5lwn7/qWsSl5547YgavSuBLva0G/1eFdSxr5j+kNpV/4/
         Wus/uVRx1YicoVJWrqdqkyS08feJ6AtN783KhlXBEOquDb+IqVYHrLtf0FPXv+gJh6/Q
         t+elrsVqDdeJw/uz8cghtW+W4V7IwJI/S2E4aWpiaDRq8hW5AMYtRbtYm1dakex6oeyJ
         /iMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581002; x=1798185802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VndCB33OAzPTxiGJ38ue7Ad2kwdBUjmuQveuErBkNV8=;
        b=1TWXXVT6s9LHPTYzZNfNheWg5ITZiwZn9R/MoYF6GIIn2lx0Ahd5mrEJRW0FcXIvOp
         xTqgDAG6khyI0kNuUjpIiqYZ7EFbXfaSUmG/VFaW2PbKy5qDEgkEQKlNHjczcjIUb7bh
         jXv68dI9J6qNH8k69PvKaFlHtAWj4bKBhmmA2/Uo5qDc9Cl+T89ax55EKYoIMa46HgQD
         PRXbVDX681jfeOW/0JzwN2GItv+DRvgrMvuBn3O1IRyw7H3FJYIdWb9BO5kI3BmSFXZY
         CGfnGeM5Af8Jr3Jyfpjt60FIeVF8ne98nElezxwURz9G496CGWXmfh7ajn4SmMvXYGJ3
         0Gpw==
X-Gm-Message-State: AB4q+uEbiOyZ85B4ZCb/HHXj+v0kvrWM+wQDUAWDs8G3vnkjMI5yjZ4Y
	uvFR+062MEJ8roWLjlBbs+ECXAoyidl++IUPqPf+MTvNevQCyFGHX84vcb3/k0UqUBUVtom0p/D
	O/bW8rEKWkiNUqgcNXU2fIOGVTEtqinAycQSH/f3hriNNQUmJ+tUFmTyMInf/48zw
X-Gm-Gg: AZFdTZexcy3i9ZGDL8wAWgYpuf3UW98uiecsCAZVqGnkYfIvU6otAUQ6xxtfpQ97W5/
	XKL2sgznBI+gLlv5cygY7ZZy9hHMtGNHPCOioWNts1RCUaFgnjaEnAJt/ij9BdQDmPaHrDMBAup
	VqT4I4RwfJW2Q3JZntHoqfLMDBneumY+OE0NGy7ddckdodIi6bOU7fK7TqelKq65mcAeWLIrW/h
	eGVPN+Yhh8jPXAivZgNISiFhxluRbdiYkM6ybhStS3vHyViSrLziPHVBnauJ202KRBXrBsr3zNT
	S267nKPE3wSpZ2jmIUyXOx9lOOW9H+dMjEUJBMykyIZ4un5jJ7hn8Iu8AEGiNO9XQcqHSxBlujX
	vlXick885omx7vpHYl8nny2igijvskwTC8DkWXchjjpSSTwCFz7cfkc2x6Y2yHNt8e0QC5c0+sY
	Y02Gl7zBU0FJY=
X-Received: by 2002:a05:620a:288b:b0:949:caf1:ff98 with SMTP id af79cd13be357-94f116210f1mr916346385a.28.1797581002522;
        Fri, 18 Dec 2026 00:03:22 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:949:caf1:ff98 with SMTP id af79cd13be357-94f116210f1mr916341185a.28.1797581001940;
        Fri, 18 Dec 2026 00:03:21 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm373266325e9.15.2026.12.18.00.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:03:20 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Erik Wierich <erik@riscstar.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org
Subject: Re: [PATCH libgpiod 00/10] build: fix build options inconsistencies
Date: Fri, 18 Dec 2026 09:03:18 +0100
Message-ID: <179758099579.4534.3671339189513546203.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
References: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ChFMvRF2FEgUazS94KNdxXqABIeRTK_3
X-Proofpoint-GUID: ChFMvRF2FEgUazS94KNdxXqABIeRTK_3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfX1UxDv47BIJf+
 xz/ezCQYxPFwx7bpiMYEZEHBQlBo+soLTWqSsKLkHA4LmwulZpTJ998PRMTqBdMUwBgBByCB3nV
 N9zvmmBZCCEf+eoIlD5Nlr8tFVIvDsWwBiaF6J8C7zc6V3B1l+YR8CtY1G3BoSktPdwyF4nhpfT
 CGxdENcV0tduDihGj3iHSc9kPDWLcG4jmV8MhL1wk95EtsjmC0n/wqGKjIm/f/kIkui3Jp4my/y
 z4EimyON906RO7dJ3r60HOv1XehkpoycnisjCztf6zNonMSNOcU5euo7Lf2VByzOpIwBDYs/0dX
 1te/ncgoV/v6If2reFeda8Trm3KqELxIwkeWr6obENqINav/be4RwCPQvACqKmY3PUVt/8IVOQ2
 W8TylSq9JT5ti+Z7pktOJn3WdOwGhi/BCn41bC947eKhfnoMof70Q4uHP7rGLs3TxEEemXn6Mwo
 BJC/jX9V6yGcHnlzx/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfX6d8cjdxTBAe/
 3TBOl3V5RtZx5crr1GgeBvqPSXO41ygMkpSafAoOUrawfsZV/fzOwUDxhu8aAW6Swcxe8wPL+O+
 NingC0WnXKHTMT7r2j4+qVmtUaRHkIA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24e8cb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gtP5Bj-ooBFGA_af8D0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180031


On Wed, 16 Dec 2026 15:34:40 +0100, Bartosz Golaszewski wrote:
> Here are fixes resulting from an LLM-driven audit of the meson build
> options.
> 
> 

Applied, thanks!

[01/10] build: don't silently override -Dbindings-glib=disabled
        https://git.kernel.org/brgl/c/1fbe862e0c62cfb168850f3b903ec8375054bd0b
[02/10] build: don't build D-Bus code if GLib bindings are unavailable
        https://git.kernel.org/brgl/c/505bc2fc5f5760adf8929b863fe2d32cbdaa8a74
[03/10] build: make Rust bindings depend on the test suite
        https://git.kernel.org/brgl/c/bf95ac1860cceff1d864ab484d5a63a4eae0d1f0
[04/10] build: don't require a C++ compiler with -Dbindings-cxx=auto
        https://git.kernel.org/brgl/c/b950b7ded222b9489683871b07f92d47f42359be
[05/10] build: don't report introspection as enabled without GLib bindings
        https://git.kernel.org/brgl/c/78aade8e202647094cd8d6f94a100d87a3a408ed
[06/10] build: don't report systemd support as enabled without D-Bus
        https://git.kernel.org/brgl/c/a00290175bb8ad244a16b47e8372e8a6b36851d9
[07/10] build: don't require systemd.pc if systemd-unit-dir is set
        https://git.kernel.org/brgl/c/0c698f946de7978868ea13b0a66d630e71d23ec9
[08/10] build: install udev rules where udev can find them
        https://git.kernel.org/brgl/c/86b04fd141a6ab555384a27055e82235ac0ab5e1
[09/10] build: tie gpioset interactive mode to the tools
        https://git.kernel.org/brgl/c/7631e96d54434b6f1259b99d407b2fecb06bf027
[10/10] build: respect the bindings-python feature when looking up Python
        https://git.kernel.org/brgl/c/af03df7ca74b29f4bdef32ec5bcae9bece6cac75

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
