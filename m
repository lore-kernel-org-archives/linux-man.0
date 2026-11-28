Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875460;
	b=kQuQXG1weEPJGSypOi+WXW9HKs0M/z6GBRkaGfyqtdZrChr9gHeh8paEjUkJ3T2Gy5/y
	 o53RyMW6+14Us36lE6y/+qlCLSZ+orfDcpX+Br6unQO5IoLc9GlR0aFyeL64NwGLAbiUN
	 lTQ71kIvDRxJvK6UUebkpCzp1WFwTaW91Vyun+qjU7MGmi493V4aZRoYwxa+Lg7Ao9OUU
	 VPdbvzOOcyNKyLhrdeToVG3wXF7hbuQasiJl08UrAT08iIshqcwK53inulsx188jQoY0Y
	 8CAgzcJvYFEFD4uKicrRTJYkrVvkaEqBXxJJ2EXLIgYkDo5zSxYIRBq/UCxEaRmYzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875460;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=wAETf3KuvnHM0/OaSHAd6v3aXVsq98YtW4vE8G/OEYQ=;
	b=4m4du2HWkxiHqdH/E9LJga5u2KzrVjFqiTEzGFh7yFltrqoUQytuoIzQcK90C0Mdn4qV
	 cZbx0uYKMaEp2XCJbeaW/DPt853Fg88rN/G5dtCPdlDymw2T7eFUbSwqlMgzJmpp5SAuG
	 JmOiAXNh8943MUHc7rJ6OzG69c85fcD3tSfCcvbfGMpRiouaHW7EDUGlVzrSTd+NT0HiU
	 co8sSYGgzhB2DNizryRNnDBF0RtOfSc+TPx+FX2bJuiveBmNlgruzpcQ/EupZ4j6mH+qg
	 Vrws6w1scbRUSJHv8KJyTtm5ekROItmjbsK3JE9A99g2Ue8X/2ktEjpJlBxX+EuVwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=kE0ZhW7r;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7202E606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7202E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=kE0ZhW7r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=wAETf3KuvnHM0/OaSHAd6v3aXVsq98YtW4vE8G/OEYQ=;
	h=Date:From:To:Cc:Subject;
	b=kE0ZhW7rEUjal408iICdRfTtf8A+RrCCDXM2ro+p241gmhMQ9R9ozBfVgiupXnHmM
	 qc50GYs1y7EgL3LNy2PL+jrK9QrgExoDmYyXwzvOhD88BRAH1LRQRT0HQNJBpsN5H+
	 GHn8Cvo+M+pb35GHknh/rAmiMIU0aVaFCdQ4BKaa+RskiIEwOw5rbvO5TO0y/kqzkK
	 kWv9NvYNFF/d8FgojRaxABWEWrLkUqVM8HHIv8/lJ99jeHXE9TgaXXijxCGuhU0eoz
	 DCa2oxMEXSLmNRzG1cXl1kDPUFmAR8KCTl7+/WuFnfE1cYODaLk6GZ30UWD5vi6TJy
	 A+4/9ynXRJ/uw==
Original-Subject: Issue in man page PR_SET_UNALIGN.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002171D.000000006B0AE276.00232BB6; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <awridsknW5Y_Zj0l@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    on Tru64 →  on Tru64 UNIX

"Alpha also supports an additional flag with the value of 4 and no "
"corresponding named constant, which instructs kernel to not fix up unaligned "
"accesses (it is analogous to providing the B<UAC_NOFIX> flag in "
"B<SSI_NVPAIRS> operation of the B<setsysinfo>()  system call on Tru64)."
