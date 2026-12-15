Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342476;
	b=jEyX4RskpVbcvFzk+9OBVZevTBJAijeZP/5fzYwC+ElgXW+1rGwniixmCjdexOo2nOA6
	 y18yMhmXNnNm2hVukdh8UAsbHFIIYv5RiTp6hBXPsfcjzs17d03LQPcowuJ/0ZidjTE2o
	 wFlSUliSs6zB2w/5tslCiiFfXqvuHyiscknhOaQpew+6KNWUKzufTOE+oIIsKvV8LZ2GD
	 DFh1efqkZfK3Qa3JvRd4llYB+K0+HRnpVceG5M7kBgktcx6uANr5kzxWG410ZpLJdlIQs
	 qwms+CegzlbiZoI+yatxvrSWQABlJU43wUPfZa2juvMkK/5IZes81D2KVUmLWKd24ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C4kmtkaibJUGmOwvutT+ppQxQ3WF8oPwpQ8eU4CRnTE=;
	b=0/E4W7OhUo+sSvfYYc0sPEviXEKvtfTfwdGtN0jr5rk8UiL1oZoqdU+iD2BfzbTKuY+T
	 uRj4EZ9MMFTw8JSBW4op4c+5LdWmpiFOnZPj+72iHblE8toPeT4MaV2Ayld3J/yarr3Cp
	 6iMl3DauT6iOMqeWeVZX0nucq/WpYIk63gsCuzyahR8G33IyBA9LSTxIsAnkie2wiC1dG
	 /qSOjphLVBp5+GNW3Pqmj+Jt9I4Tc7Mh8uLaAnTA18Ju6V//Y+zaiKVIQt6Prk1S3GNLV
	 G08Aw5pXMLwxIAa61FxxEJf2hcXof8nItqhoetAZJYCFVnI4lZfROgr+bJFbkoAZLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLYmskBE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C07GHfLB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC58606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLYmskBE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C07GHfLB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VLv351413
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:47:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C4kmtkaibJUGmOwvutT+ppQxQ3WF8oPwpQ8eU4CRnTE=; b=ZLYmskBEgXA5ZqqT
	+rFksol11P+wA7gJHJh4amXfIAA/Xb0wHwudhSKzQC+XuI/UIrBPfbn4t0UZa+Ym
	6JbiQjA5u/ca5Z+OCeEJUmgLyM2RZXKdKOpYtKF/oauforFK7jflEar9ytkk/ZQE
	5r6EY9ujdOCtNHR/iaYhHepJ83lzYZ8XCUQe7f6TM3ItP0hzXpi2FNqmnmrBDOt2
	myZgcNvE0KCDntrai48YE2cECngb3pFrrB2tshKqp+x1EDRGbpNXYPVMJk5JqSn6
	vK9DOovycREn0ydfnLTtqGbcVqYzg+DM3P1QNCi0Pi6HKcLDDqR+1bwR5l3cm+aa
	XLbl3w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gunbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:47:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-544019b1831so13701871cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 05:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342474; x=1797947274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C4kmtkaibJUGmOwvutT+ppQxQ3WF8oPwpQ8eU4CRnTE=;
        b=C07GHfLBBByPLljktK5X03pHSD2AyPIi18xkQVJv3fb/hNx+NLW/mO50JoHPbcL6VO
         9/ayA3p9P+bvG9epFxwa9yWcevSDdxrSg1uVTUTYBXQKmTM9j1hPGlpAlT+Y3uHvJhte
         LIbf2sWzl+TpwaVADEU0rDKmQYv5k3bnCt8EYDzdUZHHq0CsjZISGWXYyNTaqHnqqIKF
         wBgZy39YyZSdzgXF/DaOb8ks2H71warBbbccyuShUWzubV7CGML/saROyWKbc3BjzjZR
         odv87Hc5v6jpCcEzgwnTlcjrwYTP4lfrukDwe7F0TpIbC007yDAPCOLZM6qAt5ZUTWKA
         aSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342474; x=1797947274;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4kmtkaibJUGmOwvutT+ppQxQ3WF8oPwpQ8eU4CRnTE=;
        b=L0rQtUMCimCUdA08a0Mp0mYykOh9bNAnxTWRikPHFwVgY2NkuDhmOkjzeOmB54QEWG
         BAB1QERpKIYDFhqUhQJUGDNeXxWgyZ9boI0LBg16ha7KvMHclay6M+IsXmb6/e1jGdFL
         Opu0jk0QGsC98Kz41ga71l/si3p8AkDLhXqxWtVLXrUrVPcnyYuqumcWpd5/sK32VQru
         3WRJBjLC2lV4c5f2Wk3OuNgfT+iFbXFt2COeAmii+aT8UCrx6fz9FPYPxc8i+wCMlio8
         avtPsSVlMB7ABj4rVMjXUCU/NrGFm2Lz34nirNzSFr0H8nFxr2X/MXEkIJmKmTlnlrGq
         HGLA==
X-Gm-Message-State: AB4q+uGPi/AJZAH9ldSQ9YnEsbxuDfwiAQqGwO0WDIOmnsmB3myrqK+w
	LC14xbG5E/YhRnw2FV6Rvr6jCd7v7beQURP6wE+3I4PLOHpcRf5G+TghwbYgRAHsOAqvz96Nng/
	8aNU4Yu/0qecZA/IIC0V89Mui/P5HDmxRJ+KvLF/lsyvDdJIMIk5voIQvqbxp2IMb
X-Gm-Gg: AZFdTZccvL1JnlmewKyUZ+WeCh1tMgS0BlWcxpjyIN8HNfNRBR35Dd3ZozXMLj6mMPs
	ztCTdnRbimbIgltcLuhHTx52mceMUQe+VpZJtOTu6vfdq+dLFyf6tgN5ZmRoCCFoslFzmRRLgep
	+fADgjkAdAYxG1bc7S3tuAlflQ6xXKgWHse2EeK9ZE9wmhioHPW0uicn+KL45VNpxbvQnt2Md6d
	OEp1QESWPLD4uOBbM+w1iPxJYrv4zcLdUdM9lrT9MHiC7hXtnX3WNs3taMsgMI2SZ5K+7WUP1d7
	nrJBF6o00r4KMTNBlwUS2/4LUeg41r4JxThdHa19B66g05XvYKj5Qhn55LBzSGLyKZpKXluqHrP
	btrg4+sr1FED54On7I4blOJzjetS8bp31hjBIedkEXDNtAt8HKYd07FvFq/Z9+ohmq0u7yUsVby
	m4zBLb/Ev4ozacGj11PBja15rNh/scCZOaifLbuCmHiHSWpi12YQZiT8Q4p69twR8RU6RZDSQ9
X-Received: by 2002:a05:622a:a881:b0:560:2bbf:8df1 with SMTP id d75a77b69052e-5602fe12fd6mr39353901cf.73.1797342474268;
        Tue, 15 Dec 2026 05:47:54 -0800 (PST)
X-Received: by 2002:a05:622a:a881:b0:560:2bbf:8df1 with SMTP id d75a77b69052e-5602fe12fd6mr39353331cf.73.1797342473675;
        Tue, 15 Dec 2026 05:47:53 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm56939875e9.0.2026.12.15.05.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:47:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org
Subject: Re: [PATCH libgpiod 00/38] tools: assortment of fixes
Date: Tue, 15 Dec 2026 14:47:50 +0100
Message-ID: <179734246798.47587.4630015861002971441.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX2F/kMI+xBV+d
 zjqyssR00eo3yEht36bI5ouVo8KfEzkNI6Rk72HSOaaUtzHM4jWYbdxUPZ6q+TD6l5NKEzfd8Vr
 QG4MofAqCd7L7rqlJNGSaoHDiJ3XJ84=
X-Proofpoint-ORIG-GUID: KoJRSwRKiUOgkh1crYcDgkoHGKXp1TKv
X-Proofpoint-GUID: KoJRSwRKiUOgkh1crYcDgkoHGKXp1TKv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX6xN3Zh5qkjra
 kbXGCLYVUip2hBiYP3zvwffwMwvTw9BSipcDF41o+yggd1EFzU9N2Zgwsri4sdJtvuXkbi6Yxky
 MOILQF0xiJkcgB0+SmXqSX7VZSnLSzmhFJW3oxPVm4phR+QdAPrpwkfSX3JjRNy/ndDKtsiNtN6
 FlSqw7TCHU5O56Re3+sJrNh8y4dJzsizSR3rzqSKxrea3XWsrKcwt7qlKJjRxv4scnsprXGHdPf
 5P4zH69EoSy2fqUe/0p4rRFuFZ4sjsvtKfSR4RGOSgHp9AqIFC33FxQM4AE8QzyR3RGIMfOCUIC
 s+ST47tXv6N+qHQArnGEKn6w3vdL8OjdEP/agCJPTlfRaB9+qR9Ezly/CAGht2sutKzTlLvIuZE
 LANXbno5pONjk4wKDjdANgARM4KLOLqMsePIQBXza3lZeFkhFBuEEWTSVXG2b8CYXukrmr7hnJZ
 bPBpNTuYJXUbZllGWbw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21450b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=WlMWxHKUV_7lEivmKqYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054


On Wed, 09 Dec 2026 16:18:10 +0100, Bartosz Golaszewski wrote:
> Here's a series of fixes to gpio-tools. Most are corner cases clankers
> found in my implementation of gpioctl that also apply to existing
> programs. There are some fixes for gpioctl for good measure as well.
> 
> The fixes worth backporting to stable branches come separately from the
> test-cases in order to avoid backporting new test code.
> 
> [...]

Applied, thanks!

[01/38] tools: gpioset: fix a crash on blank interactive input
        https://git.kernel.org/brgl/c/4a68c008ec78239c9611c6d514434334e9de3782
[02/38] tools: tests: add a test case for gpioset interactive blank lines
        https://git.kernel.org/brgl/c/e776a0105d85384dfa48b96d724230d6c0df4a1a
[03/38] tools: gpioset: exit interactive mode at the end of input
        https://git.kernel.org/brgl/c/c75be24f70644ddfa92fe0b49b0b0d649e783986
[04/38] tools: tests: add a test case for gpioset interactive end of input
        https://git.kernel.org/brgl/c/872d46384e89df91f88ba4f97ab7d048990d25aa
[05/38] tools: gpioset: keep cached values in sync after a failed set
        https://git.kernel.org/brgl/c/cba56f60fb0fa011f7aa95e3022eea0f3a5b4921
[06/38] tools: tests: add a test case for gpioset values after a failed set
        https://git.kernel.org/brgl/c/a9b9f80f49dcf00280e4db3d530d4f9296dbb4b0
[07/38] tools: gpioset: exit with an error when a chip goes away
        https://git.kernel.org/brgl/c/80f0bc22ff926b58b3a9286549570055e9056a30
[08/38] tools: tests: add test cases for chip removal in gpioset
        https://git.kernel.org/brgl/c/50234abeabe49d09cf2d386de90c640afed151e2
[09/38] tools: gpiotools: fix double free of shared line info objects
        https://git.kernel.org/brgl/c/6fae26afcc18a21db1ff481124d058d696f23eb2
[10/38] tools: gpiotools: don't leak chip paths when resolving lines
        https://git.kernel.org/brgl/c/54ba7aef325d5cfc367b8416a54a36f0524884ed
[11/38] tools: gpiotools: don't treat a line as a duplicate of itself
        https://git.kernel.org/brgl/c/f4088df3b83151803f14820291433cb18c64bc25
[12/38] tools: tests: add a test case for strict mode with offset as line name
        https://git.kernel.org/brgl/c/d0d2494c5e0d1c3cacb2ffd0517470b6c071a00d
[13/38] tools: gpiomon: print initial states once for all chips
        https://git.kernel.org/brgl/c/d1921eb4ada90108e5385ce8fb0672fb57f433e9
[14/38] tools: tests: add a test case for gpiomon initial states on many chips
        https://git.kernel.org/brgl/c/4ede3f7057ed6545d2b3a375b9991d92d2f23a07
[15/38] tools: gpiomon: don't print initial states in quiet mode
        https://git.kernel.org/brgl/c/2f1dc23aab80667412adf27671dbeb1608a1204a
[16/38] tools: tests: add a test case for gpiomon initial states in quiet mode
        https://git.kernel.org/brgl/c/aee0e5279f3ecf81fa445193e1ba101097ecde99
[17/38] tools: reject malformed numbers when parsing offsets and counts
        https://git.kernel.org/brgl/c/bd568476a19300681f98a3150a97847dfa53f6ee
[18/38] tools: tests: add test cases for malformed offsets and counts
        https://git.kernel.org/brgl/c/c5ca9622a37188764c4454470b5a5dd20915ab21
[19/38] tools: reject periods without digits
        https://git.kernel.org/brgl/c/30aef59cc39ccd6ce83c62bafb01f36d54b8053b
[20/38] tools: tests: add a test case for periods without digits
        https://git.kernel.org/brgl/c/af518c7af56f8e9fe6e753edfeff7ecdac6b9872
[21/38] tools: gpionotify: fix the error message for invalid event types
        https://git.kernel.org/brgl/c/414aa2f6acdec37f20d3ea319839df2e14e4c1a4
[22/38] tools: tests: add a test case for invalid gpionotify event types
        https://git.kernel.org/brgl/c/b55baecdef4536b384997c9e355198441bda5608
[23/38] tools: check the number of lines per chip consistently
        https://git.kernel.org/brgl/c/ad8348b5df8567ac4a4a6ca65b9d75ab10c736ce
[24/38] tools: tests: add test cases for the number of lines per chip
        https://git.kernel.org/brgl/c/59e5ce2d041d0a6409676a8feee9174a5cda381d
[25/38] tools: gpionotify: don't limit the number of watched lines
        https://git.kernel.org/brgl/c/cd24c6b7b5aa153853a0a76f5046d1f3e8a5fe90
[26/38] tools: tests: add a test case for gpionotify watching over 64 lines
        https://git.kernel.org/brgl/c/70b8ba4955b95ef9079980480f66b9021ea92463
[27/38] tools: gpioget: hold the lines of all chips at the same time
        https://git.kernel.org/brgl/c/f43eed5437c7f1e5a855300a72e46779f3fb8dfd
[28/38] tools: tests: add a test case for gpioget hold period on many chips
        https://git.kernel.org/brgl/c/e99e50675cdd8fe9ea5673330120d8fd1671162f
[29/38] tools: gpioget: reject --as-is combined with --bias
        https://git.kernel.org/brgl/c/cddae39739c51976905e403edef3cc14551a7db3
[30/38] tools: tests: add a test case for gpioget --as-is with --bias
        https://git.kernel.org/brgl/c/adc8123a92cfd2ea34557afb8869b8ee50895ef2
[31/38] tools: yell on errors while writing to stdout
        https://git.kernel.org/brgl/c/6b2ac4af4bad259e1553f58dcd73e64dd7a53848
[32/38] tools: gpioset: reject --interactive combined with --daemonize
        https://git.kernel.org/brgl/c/d0272920f0df9293d7767c45df090127b92338d0
[33/38] tools: tests: add a test case for gpioset --interactive --daemonize
        https://git.kernel.org/brgl/c/bf704b3d8468f9527950fcd6501ad21960c708b6
[34/38] tools: document the default 0 for --idle-timeout and --num-events
        https://git.kernel.org/brgl/c/93baa67f74c862549b3632bf7b5f6d10bdcd39e4
[35/38] tools: drop the comma before 'and' in banners
        https://git.kernel.org/brgl/c/27c39fe1e527379ba2a1bbc9055ae44eb28bb45e
[36/38] tools: tests: add a test case for gpiomon banners with many lines
        https://git.kernel.org/brgl/c/c414910956298811b91c843166ba2d476a2c0247
[37/38] tests: gpioctl: don't lose edges in the slow client monitor test
        https://git.kernel.org/brgl/c/81af089ca98e4454ce8fc3205183be6b346d3eec
[38/38] tools: gpioctl: reject malformed offsets in set and reconfigure
        https://git.kernel.org/brgl/c/71e5115f46c8202fdf0a4dc4e1bfa07b6739e534

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
