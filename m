Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875462;
	b=pjNsiL/r8A68XV7Zwr0mztAQiW0ksl6NdTlY5snZRK2nCCFacO16B4POyQd+YCAqkHfC
	 tXBq+bw8xNwzf8j2stWILqyi6iHbjKenvKDqm+pLiUnloUC1qRiTbu0obfhFksEKXYqKX
	 2e2y4pZTsP8xIKbc9REMHRoRs2LJ4jDDmFdy1pUQX3VLvggyLzNGzgjL4AAOPWPzI3hlq
	 +FcvKJl3iLyk32EvRmYu7z2xrqr2qhgedYaQnulL5rQwgiSMFfjkv+F4iB/Sf+0PDpOt7
	 z5zTdfA20vicS1MFV562uK+BS5K8nIrzIEKLpzrGM9O/n4z8KCbGUfPp7GVFUEYZrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875462;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=EA57d6G607IHp0BdiX6g2IT3vxb6leI0HNHPVy9gwcw=;
	b=sUxJ823eiZsbbov9vyufinZnuG2eOxmdH/xr+x083z6oZt5EKuyA72HoUGRpjU7iTne3
	 v13k9dC8M9Ze5ve/Svc/FVnK4/mK2xmA8GXojabKRqIa+3PeVhnLHmjdJXM8wWdlKH61F
	 EizfBRsLmlOmF3my8JQv5gfTW8FlKrUWEk7IRqbkLr58T1jbPN59EcNpvH1EuKXnK3jbr
	 skvg4Xd3FlicvC3OHeXaUUgT5XDkjHEsrHUTdnefHnpk3ioSvQS79YCe1b6AJbQT9VIsy
	 04B6HEYPxMx7IxIbeDeI3wi4iG8mZefRacAFFYODpZOFkzRIHbrBWSxfexfP60dqHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=UAQgmjCs;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F175606A326
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F175606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=UAQgmjCs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=EA57d6G607IHp0BdiX6g2IT3vxb6leI0HNHPVy9gwcw=;
	h=Date:From:To:Cc:Subject;
	b=UAQgmjCsGSXe0/nxngnPZGLF/FrCbVU57+cmYF+FRLxem96JqagpPulMjF6yBM+u/
	 /NLlXKIEpmN4wojfGfJ8rKUUXd/w5gQtKS9ZzTnJpoEqgfStwmCAxYO5qtBV6Mxq+9
	 gGmrflIKPh3yu8qxS+JjRy5f26CjWp2ETxeI0sOy6dvDXCUovr21N7eOIlNtC64rNq
	 cW/n2oD12WaJdFZaAWAmhQWCHXDOz1b2q7sQYWA+p71nAzEm9BYmmPWdj2p5Uhnz9S
	 Qu7lwkUFVJayoVeNq/ICRwRUbTqgcCfFwQ/QXfO0PYreUp5FrzLrddM8DU2rr8ZOhb
	 fNzoRB79vs4wQ==
Original-Subject: Issue in man page PR_SVE_SET_VL.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021760.000000006B0AE276.00232C01; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <awridkx5rU-XWjlA@meinfjell.helgefjelltest.de>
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

Issue:    E<gt>)> → E<gt>>)

"The bits of I<val> corresponding to B<PR_SVE_VL_LEN_MASK> must be set to the "
"desired vector length in bytes.  This is interpreted as an upper bound: the "
"kernel will select the greatest available vector length that does not exceed "
"the value specified.  In particular, specifying B<SVE_VL_MAX> (defined in "
"I<E<lt>asm/sigcontext.hE<gt>)> for the B<PR_SVE_VL_LEN_MASK> bits requests "
"the maximum supported vector length."
