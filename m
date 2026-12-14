Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254258;
	b=I6jj2XXcLmuZbji0Y2VhrXlyqNFW/P7JeTapf15CTKJsHiwAAWuBbPpHnPipkmbcrDCo
	 mwsULiV16PjrVECU8eYQfkC1Mcs+psLTtrjXGxdL85ZRpCSVsb3ozhlqEQHaOu/RAc3J7
	 sMhpxcBQzJUxEJg4bXHDSrFzAVSDgsIxEIaQJjQUFwhlZenG+hG/QTvwmptEdEt5qeDFN
	 GydJLJpubMucN0a9/mWX1VZNlvFlbZrVPxDg15NpNhPYsK2jlrLt+2kojlqzL/KJRUM4J
	 tVKxO45Yy4Txd1a/qeG3x2V/iLLsbD2rFfinGc0PTxmwgCo0ss7k2HeIqqtrvud/chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
	b=rIz2kQdCQbnSwNtx/Nf6KnIJqu/Lw0VbGNwKDqJsuwPNhqjS3//QwSTSqHgN6N0FT8XQ
	 4EJxQUYy1ZzaxOv7iahG4JhN8VYScEkSiR2wxguPZ48fy0cABTZiJQk/RaTgo3kTysBQy
	 nn1m07upUauFWGq6Gihlydh5+hWzqeOO6KDul30WKDpjlZIGKV60QIJYTifyfzt12HAET
	 aOpiaVeUbVMb4Wi3PSdfupvtczIMw6OZpGSyd+aNim6jArfsYB5uLEAHemawy1R4oqBKR
	 WBknkZrnIqM5O/jdVANkvf0byaWe5x4/dL4T5YcNi0vfEt9qD46y8QOL9zLDbVre+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95732606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95732606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHUej633939
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetP
	foFeHqJU=; b=E6gtRe02q2K4MXoDfmWCtqSCgBNNg7upqv7n9xAT0xFEV+bIUqj
	AIyh1zaKURsofGLOzgfSqV4e5ptVY0CRjkEetSz0HREAHwh7QE1h7DpIh4Mk2tqF
	vvkcf+v53ErnT0CFfnj3anT6m2cfA7pGGSj8KoqIw8HWVk3D0GFLWrApGZt9bTC5
	CmuXpFTnCcE4lZjkT7Z7X4P6wXtYVeR19j2pfIgem/v4zDEGrwo4gsfthaY4+e1B
	juFfeQbxQeQsP/RZtBSxZ3brUzUGU20mrz6Qef+NfxKJcw26ZkhL1jr8HtwNDoYS
	fuZuupp0AnOJrHedJAb4PqFnRVhDNfnCGag==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjb4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5560129eec.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 05:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254255; x=1797859055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=hinPVTq2I9w71NsNfcXMK0ul+SrepDmBA/7ME1NS2HPCiZr9FkxyFzBSNEjei5KXWd
         p5pW/NIoRqaIWAmZ+5GssC3A/HY+41mhdNg+38eYxOMqFrVP4lx8QFVrnpyXWNRgsADb
         XahlywZqm7froRpik6G/xeykUmWJmvSwtllWmiSWkTBY4nylX7L/w+Uj7yMhZQXDzPKJ
         2102S64hMuPFW1uxXMbqqfP8Mbu2AWL/1oZ48/CyE+y4DYqQvAV4MhEFTaFsyI/TdUJO
         3dejMOi4Bj52DzUxIEcDjbBM+Bgd4qmp/C73C5T2vQYlQCio3xO3tK5sCpYkrxKlUn62
         sIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254255; x=1797859055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=u0KywpHPuMSWusNzQ3mKpjH/Dv0pSmWdxgElRIm1hjIGfjSULAcUFcHkrEggDEHL3h
         n3oHZT9eVE6yHwjNPZQ422kWWk/NDcRaAXN3hDOlBWxDlGVv/55rWmovHY2HL2lyCPH8
         VttN1v1lu+0HFKwdjxi+/jbMLwZnKZ4poxzmWZt9ba29kRgl7XyHn9dDcXJleJ09VcnS
         hkgxwO5d9K1gpimMeegvuKosnXnw2j438aNBxVy4O05vTikbfal2tclmEPMT9+Hq8OUM
         dtBfCV1BbjY4ZEHDGS2PlRhouI5rqsy6gTisxVBxtvLaJMwG3u0KE5dWbNcqYBXajmAu
         xZPA==
X-Forwarded-Encrypted: i=1; AL+hErFMtryfRDiECxleMtAKIM1i3N8/iemTiHt2x/H/bQGCmZ20Gbp02i5ilDkmHnSlAl3sXkrLvIO1H0tW@vger.kernel.org
X-Gm-Message-State: AB4q+uGQpS97HbGejZcYElIZ6oy9NyDOUN7eeAzG/y9eEzQnyew6WvkF
	VGao7fUxx7KKNRCLWPUxLpjFUdhGFPprwYHgqCyDxNvu19UiU0e977fxznSfHB+9hPkUzvacTt9
	05IB29g9x8oAnG9GBFKzaOkD23gzQWzojgrz2Yz8X1GWxgo0s3XsR/T9cfQwrZt4M
X-Gm-Gg: AZFdTZfB9Ogu61nwHA+AtaWvguoGoxoURAtXNA0Nk7iUg0pHvhp0HbfeAdrNq7nsSDF
	2wWWfWRox31LS7EDbp9STcpGxyHkZ6YwfbUDpBpCRqQA0TEC2p9RdNRgbuOFRx+DgjJ0XniZkEM
	LALp9kpgP5hHJnamzM2KhugHFVyjWYKdwXlzuCvUYPhhDJzRBeIQ31j3CtXQwWLedLHl09ctFgF
	CJ7RskeS1rFSViZRC86tyE9MyjzaT4grMtIo5SRQRlsMLynoVBnJwoRkM7WTtNbym6k7t7pXLwk
	nGZRzphsbXAoUpSWjV7uJNqrvzhpQEqQnqVYmYAdKZC6qk4zl0r5NbBmxFdf3H7RzzyRXo5y/Kn
	7BnFJ+zTMvH6+o6E43Km0pLVekgSFl1VqZK4GPGMPBrGcdhlkqizyHigoex/GeY4EjT6uFXiKCQ
	veJWKs6DyMpSfslANYzaXAvn46fMzP5MEb6Ca8VXOWet8m
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250435eec.10.1797254254878;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250388eec.10.1797254254264;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Date: Mon, 14 Dec 2026 21:17:19 +0800
Message-ID: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX30ypdKQsePTU
 OYHq+UnNqllh/oKuHKyIsWJADKWOetR+7r/T6fkKQrVaUvKk2Kh/Oy182my2Z3n3enQHxojiMYh
 xyAMRdaOfjlUtCW1W7LD+zA2YxXxwy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX4+lDS0+MNCjD
 k6CQ2RsEonRkwea9ETswX45E4r3906YzZ0ijpF6O8adqv69lwo7ttX1UOkWwTLa07gLvMi38+9N
 uasirm66ghOQJwLKOXQBPH9LAukUWQjTudjaMHeG3o9+3bldx1XEi+4NVkcT4GL6QjaMVVEkgc0
 ujSLs4POevCuxBojK6F8u6xOHN+3YsVLfIDovhfTv/YTwq9WDaZcIFg2XiQ6Lra+suSpSqrbqAU
 UXcYCa+5X4uZg+pQwRMZLIOsfrLV88dtVfojeqGJ6CQcx5bvMdGmzDB065tuyrJll+sZkXZxFBa
 iJeLSNS0mGIlCHqofubpPeQQdPK5A5JxMJlURej1VkCb2fvn/DSswx8aSxapMOA1fJmdiIH+ZSq
 LprfO8I9O25w3cGak+sKmhVSDRkDyVSN/k1ZTKddhgs/Xmwoaei8oEs5HnP0AqiK7PQWcc+fahE
 hRJRmXZYjAD0ZJHQdhA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fec6f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KxpRO07kI1sQQOrdmhAA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 1RmyYkCqJngcnDdXd21-YzXMjizyUJg2
X-Proofpoint-GUID: 1RmyYkCqJngcnDdXd21-YzXMjizyUJg2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1011 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
even with the sound card back.

When the ADSP restarts while audio is idle, the LPASS is power
collapsed, and two blocks that the speaker path depends on lose their
register contents without anything programming them again:

 - The LPASS LPI pin controller. Every pin returns to its reset state,
   which disconnects the clock and data pins of both speaker SoundWire
   buses and drives the SD_N lines of the four WSA884x amplifiers low.

 - The SoundWire controllers. On resume they only exit clock stop,
   which can't bring up a controller that was reset, so the link never
   comes up and playback fails with -ENODATA.

Patch 1 makes the LPI pin controller keep a copy of the pin registers
and write them back on runtime resume if they were lost.

Patch 2 makes the SoundWire controller detect on resume that it lost
its state, and reset and enumerate the bus again in that case.

The two patches are independent and apply to next-20261211. For ADSP
to stop/start fine and audio to come back at all after an ADSP restart,
they also need:

- [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

- [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
  https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/

- [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
  https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com

Tested on the Yoga Slim 7x by stopping and starting the ADSP while
audio was idle: the pins and both SoundWire controllers are restored,
all four amplifiers attach again and the speakers play.

Known limitation: if the ADSP restarts while the audio path is still
runtime active, i.e. during playback or within a few seconds after it,
the LPASS is not power collapsed, the registers survive and nothing is
restored, but the link doesn't come back either. A later idle restart
recovers it. Handling that case needs a notification of the DSP
restart, which this series doesn't add.

Shawn Guo (2):
  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
    collapse
  soundwire: qcom: Reinitialize the controller after it lost its state

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 99 +++++++++++++++++++++++-
 drivers/soundwire/qcom.c                 | 34 +++++++-
 2 files changed, 127 insertions(+), 6 deletions(-)

-- 
2.47.3

