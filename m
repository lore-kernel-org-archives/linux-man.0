Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569282;
	b=q9u8ZEzxc2S6j/yTPCEu3yvMvAn44LPJZehhXGU7uLsK3J+OC/NKhhxJhcEE9C7HhLBA
	 hO3sWsoFaysZLWxF/yi0IEwUbQJT9tjXO+K6s8upOsAdbBq6HLhKJZovNa/LSeMucDR37
	 FpI/SZZbn/uDm3mZVbl635oBG7GDHTNjruFX9TMaO/hMohREnoV/7p/MJTT9N8rUW4DEh
	 2X056+jXFci8Cp2QShCtuKZzNGcJHphGO6bY210xQZWgWJEV1kuBHECRuhpmChyA8GctG
	 4GvCY3hnacB1Ew8Jt46MYkUgEeSQg14JxTxHYmLCAfJpVyBLyarV0j6bi/pIW2wnuNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=42Mw4wsaW7K5IMYOPr4Shz07DA9wsZISR0IkkAKjeDY=;
	b=ZIuOwsdy+JBRoPEiAnds5skFdHVWaD6iM/7L7Eyhus1KNjFDzmmAJtuySkNB80TtSQXE
	 uQIqtxzcIq1iFqDyZuEuv/AIEV+6O52uVMs3pn2AiiAytobJ7T0+Ftiua2uK7SvQsmLoj
	 IE0W5KtgJpnmQswdP5KvxZ/cVbmAPjrY9LCn2aSzoZ+XDjK8/8p6elx76J5Bxw5sD0Lqd
	 UXfSKVKMJffH7qEM8i4VtaLmtjkW0EylxcdR0Yny0zGqvtjrhltVPOz503mc8Vr991eoq
	 6tOZQ+JanTUippubtSleYdrAkgDdruCHS+TUex87nFz399IS7OGF5h9RFkdJiIddO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWif7WAH;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C78606A31F
	for <linux-man@vger.kernel.org>; Sun,  6 Dec 2026 15:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWif7WAH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1202322f8f.0
        for <linux-man@vger.kernel.org>; Sun, 06 Dec 2026 07:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569280; x=1797174080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=42Mw4wsaW7K5IMYOPr4Shz07DA9wsZISR0IkkAKjeDY=;
        b=aWif7WAHRDMpJOaMUVPAEhydCe5l6SHbhUaR/PB0MDjjoMYHmXexpUlg6veWskxuPb
         xnqtp9pr8TwwAn/R+c/bKqaT43GCPrrDg7BoX3SzT6dcTWOkOQUKZgmIpxuW8+/uRq10
         TxDXc3WYUM7F7X5le51x2hTX8GUNfuyqHE8OSiSGQ4X1QPPbYkc7UBISf8NSjL4AfmgL
         YbpF3qIJwBRErX+h+lfI4CPKx49tCN+9ggRTJg42EhhKxhcpSkHzweRLk/hNwVeyv2ft
         ykZE/KYMOter3fBlvMEFevD7/NGSgkik7BM/SWzxnB+wkFGEBuHZIo8IktdDOqBWVYON
         hrHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569280; x=1797174080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Mw4wsaW7K5IMYOPr4Shz07DA9wsZISR0IkkAKjeDY=;
        b=nscIdFrtdotD39IFWhZk+BF54BA5JPCJN6+z8MO671H38orlKzIDrju4KjrMq58ouk
         ugHl97xTr/Y0nCJPdDAyhAtZjOG1vK1zyMbqXN7G7Uy24PHOHNGIw1dEo+yYMVdBvke5
         tc6xC7DDiBg1xT1o64reDvyAvVm+ZGwVkAt+VbTPWAmk+rRsqKQZW9vNtd7ZIAErJz5y
         jain0mhQpY0gyFzj8ZOgsyoHOdCN3Zt4tlk+5q1GoWRkvMICz5FlvBq+mvTLeabNEdgo
         X1lEz7BJX3UISpHLVw/twg6rn/FU6y4JTLv7n5MbO4tS0ebCheyks/PYlh2+kXyxsZ1h
         TeiA==
X-Gm-Message-State: AB4q+uGYS5VXqoOVaZSBWn5JDlMWpiNWFDiiYK4CTQhSB2SfdxxAytIe
	QYc5fnZ/LUCTYGIJuKXV8OJqlp+mG+vaJ5Hh0wfxyPrEL3paL/2Ghfkzjg4cpA==
X-Gm-Gg: AZFdTZfA+8Zsq6inEbzpVGwTCwC8atik1iHEyz0/w9PecOaMe/7a9l/PDmuEVLp0adJ
	W6R6jOW3xvJrc+VFIi8MK8bjE9+q/u/GsDKOgrIeyXk6KHt8Kvwv+QeZoRPakjJBswoVFQSiX8I
	CFxNE21xQs2x2m1YRolscV8Zc3UZxzDdfvTLbImZyW94PpLYiBpf5C40lM/9M8zuAyc2Dsxkj1v
	nc70z70WhWmXHA+vHNzipA76bRoK44TbGwRTfiUi0XUzC0Svug0Bor5G5nFAtuQ3D7dkrBlR029
	22j6q6cYMPhOfMy4b/k8Oyk8n5R9EGlJRCqUtZglbaMTmF1OPyfjq2DSGp8yC9rEUW7faWJeqX+
	qwkLbWGk7oQXZacpsPereWDiJ3WRvvEJZAS4THu1/wa8RVFBNE1UTqbMOghOTO/1niAKNKYDokM
	pa3qEVwkdmcB5VVaF3Rn0cQXYAUo96ILxe1qVKYuVvF3Fhch6d9mWCn3ZfxnA4vDjJeWMrp0h0E
	Ef5Ehg/93jj+aPZH3a6PmtG1tjg9bRGozkQzdC/cJEoTFU6e4Iqn7O0fl9d7y7G/WGb0nPxHLo7
	g8c1QG9Wq6KqlDLZjXhVWFMIBX9XBroczqr8dGUYXJdxr8uUSK0IoBk77A==
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr16352062f8f.33.1796569280157;
        Sun, 06 Dec 2026 07:01:20 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm17725041f8f.22.2026.12.06.07.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:01:18 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH v1 0/2] man/man7/tcp.7: Fix the 255 limits of TCP_SYNCNT and tcp_syn_retries
Date: Sun,  6 Dec 2026 16:01:09 +0100
Message-ID: <cover.1796568595.git.michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

man/man7/tcp.7: Fix the 255 limits of TCP_SYNCNT and tcp_syn_retries

Michele Dionisio (2):
  man/man7/tcp.7: Fix the allowed range of TCP_SYNCNT
  man/man7/tcp.7: Fix the maximum of tcp_syn_retries

 man/man7/tcp.7 | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

Range-diff against v0:
-:  ------------ > 1:  295a86837ca1 man/man7/tcp.7: Fix the allowed range of TCP_SYNCNT
-:  ------------ > 2:  906d15de0296 man/man7/tcp.7: Fix the maximum of tcp_syn_retries
-- 
2.43.0

