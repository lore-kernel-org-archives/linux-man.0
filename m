Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875457;
	b=U+T65CnPWDgOvMx6KD2RzgKQ10azljMo4kH1Mu4IryoQe3r5zDY+9IVyCLBiXtIy2UCV
	 N3G17XEArSN9tmS3AZCBCzvmVCcjw+qpAfweI0TtrrxluhWUAetdFZeIZ68fXq6EkCiPS
	 QbAO0Nu3dIxYsF4nfJCTFapnXDB8Lc0NtIdt3fmBYXgaZ990dK4BgrR9avMW/Lpgqoz//
	 uyNIkB6cm6tWWbK5FT4XH6frZoUAPcMxvZxDL2JmLbatlkZvrCXZRCw61237e0/8VHGwV
	 3PY28VbRoM0/T0vw4O63q6rRIbntQnTillw6XQQmH8VmPloAiR3rX+hALNn4XhsVJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875457;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=XmOPU6IbC7+xRppexcGMSpPbEipyAoK6EyPnf3anrw4=;
	b=ZXp7V4Ll2rcRhhm/XDAqSiwhN8C1Jerk7TjanZmDa/ObJvcz8kHwYD/70xXIk/jA9U1O
	 v0EKbSX3RD0lRhR6Bua2yRbad144kNNS3zHytjZBI0UnkdCf5U+wZNxiRmqgXKIAMlpNC
	 XEb4uIAo8BaRpkWzXUBPqp6rzj2jN3mtmRt8NIu3jC2jpyqWc2i8+iybb/sJ+PB6KFpJd
	 lPzSQ0+waCMxXiiNRTUj+bq3GjlSWcBiYzh5mz31UVLMtngy/nY9vi64+ZoZLkOz/xtkl
	 riz5DjKg/8R7V0SAddwAi5oqzgrCpBVcn/jIRVFU4oeE/zU0oJVFR0aeyhC0jG5+dOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=DdARF+cY;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4689A606A32E
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4689A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=DdARF+cY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=XmOPU6IbC7+xRppexcGMSpPbEipyAoK6EyPnf3anrw4=;
	h=Date:From:To:Cc:Subject;
	b=DdARF+cY56GPQZSEoIKcUie0yIWj4me+itu5ocmzzPmRti2Lpp9L4LlLH3rxMT40U
	 rczPb6vXC0KPEtGVLLGgpIEmAoDpg6oyf0d9Y8T6scAw0kCz2F5Jl/3lHMfBBGydJl
	 atji6SVVwdvQsG6aey6bV9d8TTHum0Ebtz7+xHmZo1LODS6NCsskYd9FTuFTWSOwsu
	 TBkWNqne/33js3t0Ecst6yoloN/CJuLFDm7C6CrCOz4bNRgv/OhtkLj4nnMG/+f2Q3
	 aDklBmX7L9uUiJYqGhf6CetOO9k7z1sVidA3CsQjUaAIERfhPOdpqATyUgMDEhVspw
	 KADEezzn37Tuw==
Original-Subject: Issue in man page PR_PAC_RESET_KEYS.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021629.000000006B0AE275.00232AA3; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_PAC_RESET_KEYS.2const
Message-ID: <awridcnb4loNme7s@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    No full stop?

"generic authentication \\[lq]A\\[rq] key."
