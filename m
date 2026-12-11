Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986640;
	b=ikV075yZ+9IZ5o167qa4/o3xfqGsnqLmWaoOTIbgE6QotEQNz9NTtyGeX9nhoMU377OQ
	 ORXXi18Cbb0Qwz8v/EtsrZguwcU0PDc13ykwz3ZNiXAT4pjWwdUz0JCXGnoc5U6hJnJaU
	 2w9pyPnL+xS+lNo4HD/2KyoLWqZ8GxBLE0AwEuOPAp9KtPwByMFQMGtM/9Kml6INut2zf
	 Bxfaq8euJOt+mruwxJheS4Ai9n/4e4aj/wCGHjksMPBH7jxwtMrNVg6wa19HFh2lbdSKC
	 SleuRKFG3vw6mcfM/YC9+RYAOdeUJC8kPZj1lYN5wku2C+kHr/xvXXdy/R5jvaUVwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b27RpNWE4nl/TSHTXHxV/GQp6ga0Rh7Gcl5UKotNk7A=;
	b=UXpb3FdvEe18rU0VENw/AeyWjpNc7Jp5mouqWxZWhdTW1+mEOitl2BS1iZWUjnnKmHED
	 x4glYjr7Sa8zHgQ6eL6kHoJt6FBCwYLfEtaKUy0MUPHU0D/Ft0g0vh1ecPCark/PWlyBc
	 kKjTGYWMEGNTDwY57uf7TYcx0Ar34JxxL73cz3bbB8Y9dZodobRJjCmPW9IviZSME/SiU
	 y5OnB7mrc3/MQqOn58+JDSnfmt05Wx3YZfLTIAF//6KuXUUaT/ylKd/6ZIydyoNbqMBgM
	 Abj5weaO/HxXU+Ufuc8Je+eEj0QpIFPBDNHX2TEtszFuHTA5G5AEs0qOdbFUA8aoNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQtlsEAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hCKFI/m/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5DF606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQtlsEAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hCKFI/m/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4uw130731
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:57:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=b27RpNWE4nl/TSHTXHxV/GQp6ga0Rh7Gcl5
	UKotNk7A=; b=AQtlsEAu+MV5BFlIE3ZsvwMNbYUhpowum/5gMvVrsnPU8zHSe4f
	80iSQCd+dQx5qUczSur9qI3m1nEDuqeD9DNaSK1nxzrXfecKGaJbIWUlYWuPgUyV
	tqmPqdgPp0DxigLFK4NuJRqO4+4vI8jKL0YUL0fOG7gMWVElotBwWd+Td57aplZc
	tIL7CIQFw7nsoZ63jDGEGp3zCiTjJk2HYsyoM/xqUa8fATXQchfsa/6K1FAVczGu
	owN0BhZXHmBLl24ENDOLAd65uOqSptOd643YVrIM8y1F5Ly7Inq4KfHUligZFe7C
	0gf+4zSpc7C4X9ucqETXQAZXmX6qKq3Kmuw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gyqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:57:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so14888041cf.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986638; x=1797591438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b27RpNWE4nl/TSHTXHxV/GQp6ga0Rh7Gcl5UKotNk7A=;
        b=hCKFI/m/VJRh5ETcJKebmRTgqgSZunmW9DDlVFBYtxnFvaBqHF2c0vnXEbmlDwFG1u
         wS0SltcOmOQnmDkXsYx/Dgdwp2BrS0BXRoaYpigZwuIQrGATNGUqahRGDM6Eq9T9VqbK
         qHHUQJm2UuQEd5M9521Pk6ZtHvTbGeig6euTkIxZYMIj6WuKBXDL/Vo+QFArnN/+uFfO
         ZHWve//ELMk51qa5KLk+EWtO984BZNTMCj2hGb2FSgJQbp2Cof6ygxmrxha9hwrRWZga
         tVBdsyDGOcwQCtSXD5AMOJj3lC+yBW7j0xgD6DP5o50qXcDR+XMi7+7l8z2rlJnIr8Tj
         fAqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986638; x=1797591438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b27RpNWE4nl/TSHTXHxV/GQp6ga0Rh7Gcl5UKotNk7A=;
        b=rfRID3Aps/s4uko6UrF174ZpaJ3rwUuhLIT1v0xLFVrSJzefh9C55un/gufF+KgDgb
         iQ/ACusgKRjojvpGB/yZAKGWTOLCLG5Zbfea1bFG1AO+gjYvNwAVeCuDaE23YCqydMeO
         wo5Tcb3jEvLRPk5euXcdqzw8SeCMqNxXRywgwwpXgHf0LmOX29KPhXbTBFR1ZqW8y9Iz
         ijsjwr+0wEJB5t4Y9oqTAmiDvNCGVIbCb8blTlCnyAQVvQcsmNwvuKD0+0z3a4+SFJqw
         vmkvkZegCUGo7VLw4USK1tUgiyt/iby5iR3Fm6RByBF1YNmwAGDJrvnD8hvfLHurG1UA
         3v5w==
X-Forwarded-Encrypted: i=1; AL+hErEnHOA/2lmUqGnNxA0A67RLqkQUmRtlxVZJx8alGkzlg9hc6uAcX4n2FUbukcIiWaUmL1fQyC1A8gfg@vger.kernel.org
X-Gm-Message-State: APuU4Z9WgONaxW+tX58D2XXH7iEIO2Ym17fGHrcfVur5LzW4Gd0gtGZi
	j7vLuF4agsgHbTdAIZgkBrqcFxKa7UTEz6Ba4TAUlGwiFung15wCBUTrqTt2SUJZ8d1Gi/Zmned
	vbFIip2USlDPEWs6JPO8PiE+KxQsaImtRKZ2sT7GCnE1sj2fuFri+BJqndkbmnblm
X-Gm-Gg: AZFdTZdm1DT/7nfOK4CLI9NbDZYhBCpXn0WitaJTP1VhlY67KxxRhnMsvjtdHMqSrc0
	WFl0GW8S4y20X0TTOW9VFhFnUzcz9HxIan44KVwxl4zuLHuVfptYoL204dbs6kui6hkSyFC0+nZ
	t2rLUl23+q3HDiq9SE34k1ty8eCBivVLBSZMaEPwZ9ZYDIQv8rtqZjJElvWTb1sPzcTkkKKMaJo
	J8QGG1vqey8DkSFBCMk8FAhuI4N8ccz51aTnjz2jrWqGuOBOzDHe5/iO+QCMyLOEmpJy9jGrRhH
	XYqaE4+uPYgoHjYd0Dlw+Ue5kqSYJCOidQT4XRdI8njeFv5cFwkimEQ61cn1ULiMPSkmx7vG0q+
	7NHP6jaCuUlsPTbRPeCudbcDfWnyzB7cXDEYdY26uG/yGkoBmAqxrvoADHE2SwL79rdxXnA2ZaX
	1E1b3s2E44PqR5P5gk8Whh3WhyaIFGhPJpUC/AbzTA4LFj+QrSkSUUPZzxDLCX7ByyJ4EccuqJ
X-Received: by 2002:a05:622a:64b:b0:536:5a1a:e5c0 with SMTP id d75a77b69052e-55e990de88emr39904991cf.53.1796986637809;
        Fri, 11 Dec 2026 02:57:17 -0800 (PST)
X-Received: by 2002:a05:622a:64b:b0:536:5a1a:e5c0 with SMTP id d75a77b69052e-55e990de88emr39904831cf.53.1796986637336;
        Fri, 11 Dec 2026 02:57:17 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm37621175e9.7.2026.12.11.02.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:57:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org
Subject: [GIT PULL] Qualcomm pin control updates for v7.5-rc1
Date: Fri, 11 Dec 2026 11:57:14 +0100
Message-ID: <20261211105714.51568-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxMeUDcQLAH0w
 +wH77XJO+Iyg9vpm5hceLQFiJV/ySM5jJzP+b6eDf8jGk3+OOSBtDA2fJ3XqCcZxnFzsBJM8L20
 DASsBzOJk6MEuPNneiA7mJJFb/6C8k2BKdATzLlBeHt0xBtov9NabIkcMwRWkDrVDg98Qm4ryFc
 Ded6PcYvedbIxXL/T9M3iWie9l9QRtOjGVJuD7+SysEcKVJSUwyCIl7ocnQJZLvTLVO86d/ZSwE
 Dx/JfqzJ0E6qaz/XrlluPmVBozJTYVJjCg5OYH7yscPslM0eEMpRofZ0+Zgjg0RmNikxMXyl8ct
 4oV3KTePORCYVQoSOMIgi5m/B37qC2GiJCyvUB/PBpY5dXqhiBJd5OjtZl8PnQ8HebJo7IMX+1z
 bNNmu+SWbaHIpV2cn65okYUy9cXAFqJNBE40dnPOQ0e88xny81ugX+9qQVFviRty9LnvRNeM1Iq
 3VTso2eMoESj0SAxeyg==
X-Proofpoint-ORIG-GUID: 3RlucJmFASvGIFJTs4LfFDnddUp2btZW
X-Proofpoint-GUID: 3RlucJmFASvGIFJTs4LfFDnddUp2btZW
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd70f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=BMUBVuDNL0YA9HoSOeEA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX14PBcVJSWlNU
 heLD7EigJJp9mjop1flNJ2cKesgjLp1O9CNxROvIltVsvc62NZTi5o2jwjZ/MFQWqasFZX09JFl
 5blEUEn0L/jOW6V8AWF2IznaCndig64=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043

Linus,

Here's my PR with updates for Qualcomm pin control drivers for the v7.5
cycle. While it's pretty big, there's nothing scary in here: three new TLMM
drivers for new platforms and lots of smaller updates to existing drivers.

Details are in the signed tag as usual.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-updates-for-v7.5-rc1

for you to fetch changes up to d84438ebdf34306bd1a2936485abacce078f8a8d:

  pinctrl: qcom: lpass-lpi: attach all the power domains (2026-12-10 09:43:08 +0100)

----------------------------------------------------------------
Qualcomm pin control updates for v7.5-rc1

New drivers:
- add TLMM drivers (along with DT bindings describing them) for new
  platforms: Molokai, Halliday and Seca

Driver updates:
- describe the gp_mn pin function in DT bindings and add support for it
  to several drivers
- implement support for the egpio function in pinctrl-sm8550
- improve the consistency of Kconfig dependencies and constraints
- fix indentation of Kconfig entries
- restore the pin configuration after hibernation
- improve support for systems controlling the LPASS TLMM in absence of
  ADSP
- improve power management (and refactor PM code) in LPASS driver
- describe in DT bindings and implement support for the ext_mclk1_c
  function in pinctrl-sc7280-lpass-lpi

DT bindings updates:
- describe the egpio function in DT bindings for qcom,sm8550-tlmm,
  qcom,sm6115-tlmm and qcom,sm8250
- add missing tlmm labels in examples

----------------------------------------------------------------
Bartosz Golaszewski (6):
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into pinctrl-qcom/for-next
      dt-bindings: pinctrl: qcom: add missing tlmm labels in examples
      dt-bindings: pinctrl: qcom,sm8250: add the egpio function
      dt-bindings: pinctrl: qcom,sm6115-tlmm: add the egpio function
      dt-bindings: pinctrl: qcom,sm8550-tlmm: add the egpio function
      pinctrl: qcom: sm8550: add the egpio function

Birk Skyum (1):
      pinctrl: qcom: Restore the pin configuration after hibernation

Brian Norris (1):
      pinctrl: qcom: lpass-lpi: Discard pm_runtime_put_autosuspend() return values

Gopi Chandra Sekhar Reddy Kanala (2):
      pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
      pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep

Krzysztof Kozlowski (4):
      pinctrl: qcom: Consistently restrict MSM8917 to ARM64
      pinctrl: qcom: Enable by default MSM8917 and SAR2130P
      pinctrl: qcom: Consistently handle IPQ5018, MSM8953 and others
      pinctrl: qcom: Correct indentation

Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

Stanislav Aleksandrov (4):
      dt-bindings: pinctrl: document the Halliday Top Level Mode Multiplexer
      pinctrl: qcom: Add Halliday pinctrl driver
      dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions

Suraj Sonawane (2):
      dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add ext_mclk1_c
      pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c function

Taniya Das (26):
      dt-bindings: pinctrl: qcom: qcs8300: add gp_mn function
      pinctrl: qcom: qcs8300: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sa8775p: add gp_mn function
      pinctrl: qcom: sa8775p: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sc7280: add gp_mn function
      pinctrl: qcom: sc7280: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: qcs615: add gp_mn function
      pinctrl: qcom: qcs615: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sm8750: add gp_mn function
      pinctrl: qcom: sm8750: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: kaanapali: add gp_mn function
      pinctrl: qcom: kaanapali: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: glymur: add gp_mn function
      pinctrl: qcom: glymur: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: shikra: add gp_mn function
      pinctrl: qcom: shikra: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: nord: add gp_mn function
      pinctrl: qcom: nord: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      pinctrl: qcom: x1e80100: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      pinctrl: qcom: hawi: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      pinctrl: qcom: maili: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      pinctrl: qcom: eliza: Add gp_mn pin function

Venkat Yadlapati (2):
      dt-bindings: pinctrl: qcom: Add Molokai TLMM
      pinctrl: qcom: Add Molokai TLMM driver

Yadu M G (2):
      dt-bindings: pinctrl: qcom: Add Seca TLMM
      pinctrl: qcom: Add Seca pinctrl driver

 .../bindings/pinctrl/qcom,eliza-tlmm.yaml          |    2 +-
 .../bindings/pinctrl/qcom,glymur-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,halliday-tlmm.yaml       |  147 ++
 .../bindings/pinctrl/qcom,hawi-tlmm.yaml           |    2 +-
 .../bindings/pinctrl/qcom,kaanapali-tlmm.yaml      |    3 +-
 .../bindings/pinctrl/qcom,maili-tlmm.yaml          |    2 +-
 .../bindings/pinctrl/qcom,molokai-tlmm.yaml        |  129 ++
 .../bindings/pinctrl/qcom,msm8909-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,nord-tlmm.yaml           |    3 +-
 .../bindings/pinctrl/qcom,qcs615-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,qcs8300-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,qdu1000-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,sa8775p-tlmm.yaml        |    3 +-
 .../bindings/pinctrl/qcom,sar2130p-tlmm.yaml       |    2 +-
 .../pinctrl/qcom,sc7280-lpass-lpi-pinctrl.yaml     |    2 +-
 .../bindings/pinctrl/qcom,sc7280-pinctrl.yaml      |    2 +-
 .../bindings/pinctrl/qcom,sc8180x-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,sc8280xp-tlmm.yaml       |    2 +-
 .../bindings/pinctrl/qcom,sdm670-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sdm845-pinctrl.yaml      |    2 +-
 .../bindings/pinctrl/qcom,seca-tlmm.yaml           |  135 ++
 .../bindings/pinctrl/qcom,shikra-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6115-tlmm.yaml         |    4 +-
 .../bindings/pinctrl/qcom,sm6125-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6350-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6375-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8250-pinctrl.yaml      |    6 +-
 .../bindings/pinctrl/qcom,sm8350-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8450-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8550-tlmm.yaml         |    2 +-
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     |   42 +-
 .../bindings/pinctrl/qcom,sm8750-tlmm.yaml         |    3 +-
 .../bindings/pinctrl/qcom,x1e80100-tlmm.yaml       |    3 +-
 drivers/pinctrl/qcom/Kconfig.msm                   |   93 +-
 drivers/pinctrl/qcom/Makefile                      |    3 +
 drivers/pinctrl/qcom/pinctrl-eliza.c               |    8 +-
 drivers/pinctrl/qcom/pinctrl-glymur.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-halliday.c            | 1858 ++++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c      |    6 -
 drivers/pinctrl/qcom/pinctrl-hawi.c                |    8 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c           |    8 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |   31 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.h           |    3 +
 drivers/pinctrl/qcom/pinctrl-maili.c               |    8 +-
 drivers/pinctrl/qcom/pinctrl-milos-lpass-lpi.c     |    6 -
 drivers/pinctrl/qcom/pinctrl-molokai.c             | 1727 ++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  150 +-
 drivers/pinctrl/qcom/pinctrl-nord.c                |    8 +-
 drivers/pinctrl/qcom/pinctrl-qcs615.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-qcs8300.c             |    9 +-
 drivers/pinctrl/qcom/pinctrl-sa8775p.c             |    8 +-
 drivers/pinctrl/qcom/pinctrl-sc7280-lpass-lpi.c    |   11 +-
 drivers/pinctrl/qcom/pinctrl-sc7280.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-sc8280xp-lpass-lpi.c  |    6 -
 drivers/pinctrl/qcom/pinctrl-sdm660-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sdm670-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-seca.c                | 1705 ++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-shikra.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-sm4250-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm6115-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm6350-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8250-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8450-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8550-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8550.c              |  105 +-
 drivers/pinctrl/qcom/pinctrl-sm8650-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-x1e80100.c            |    9 +-
 68 files changed, 6176 insertions(+), 210 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,halliday-tlmm.yaml
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,molokai-tlmm.yaml
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-halliday.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-molokai.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c
