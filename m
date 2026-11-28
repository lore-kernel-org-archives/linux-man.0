Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875454;
	b=l/XT8vSvcirQ/fiqslA1T8QYbQjA+Tqo9aF9cmdCc9JTp23fQ8q65p06vOPY/3OtgosS
	 oKxR8mV4nooBoyBRpgqKvfXnNnMYx9jvBcTpX8Byke4lZ9K+QG3pGQorWMF5aim4PMgiC
	 6XL/S25i2/iO87Z7swxOxa2+d4Wk/CwVi3EhMQgDU6bHiTcrpTP05LQwgELRxf6kJXBGS
	 Nb1ACbRsIZtMrOHbATyhRbOvAlg3eD3f9dHZTiDDTgwku7Nz1/s2gL9V9kbOepimMeKbU
	 73RZAybaSepX2MWHMlbzbCFcW7zJje/Gp/9dGqoNoQXGhmW/a0Vj9u8d5+mIXY7BvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875454;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=HCPmIrPU3SjkwlCHwhFm9br3LE5ITDpX06Qw7WpbYGQ=;
	b=XBg7eC+hM4VtGAxBuUi5Yg71gptHyS6MQ4dUUJNMobAlKBPYjGXQV6fFI8/Qd1tZDeot
	 tLaBJcRHE9JjgS9/xM9G8UoCEp2Opm88qsg81IcsFqXYZ1CURA11irgIQotMzafKjYxxg
	 tD3zcO2h/MA/tP17npG/HQZwPn2iGwWYT/kHEGTskIxXLJeBboqoREpT5n+DYUObqun7O
	 nELze7wG5dVUR/HUWnVKnrNAWSRcDTmkEDoZB9MTUHoj47qpdkO1zT2NvXY9VU23+rhKh
	 rQPzSvma5VCtNe4mLI6r4NCeeVv3eJAEb/Ng6hY58BiFMUH9yeRRO2zYtuYuDC3vaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MmKu4iZt;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045A6606A338
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MmKu4iZt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=HCPmIrPU3SjkwlCHwhFm9br3LE5ITDpX06Qw7WpbYGQ=;
	h=Date:From:To:Cc:Subject;
	b=MmKu4iZtHqDhotBBd51C1ePNokeBpyukg84gVkGFuW9T+62J+cMGlZKgDfA8tWGzP
	 UAp9azcJYs46g9ZuWNCEUpMK0nXS54A9wEKK8SvzF1xnzai0qI/QxsZ18zE5qQ3Sno
	 yeNoyKg0j5AyWbkvHA4Kyn+fPyGF/6UZIQpbL9I38cgET/VSC0SaWgzsbFRtUh4o0X
	 kryXsKKN0w4/Js9zs7u1NSRTVD8a0OCuYBSKCdHra0w3WMn0seK77myL88I4zA+P4a
	 DWyqK1geM1tlf1cUUZIVfU2MNGlktf5j3tjmYoPfdF2bj5xufgDABVeYR7op490w8u
	 00G00JBOON5DA==
Original-Subject: Issue in man page libc.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002145F.000000006B0AE273.0023295D; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page libc.7
Message-ID: <awric_DItZX8mU6r@meinfjell.helgefjelltest.de>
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

Issue:    http → https

"E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc5322.txt> IETF RFC\\ 5322 E<.UE>"
