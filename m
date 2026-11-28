Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875450;
	b=grSpMATKAJ89/sVG2Mzhl+LmrbgB6HRR+Lp/Tomc/I7dinQdZeZJIU6Kfslw09NjRN9B
	 tsk40YcWttzpGtudNQbC6pF25tRTvdVfelkUffpLzZybiUba0ON0BzBkMrhsq5qW0w4aN
	 jXvWx46dI1S8c5Y/MuDeM9VydpgGdRfyornmTPbd5uMWJqzLC4PVCU3O2Qg3z2tNAjw3o
	 iXWjo2mJRLOp9ae1N0Ge7XI8e0w2qsXwMCpWxr7LIorlc/v3qM2BQG01RDPTHoPCEpTYm
	 vZyp5wGTixo96XjDn8+Pm6Nopc/O7BZOUNlKmX0VxCFAbjhrloQp7QHNZSmw7jCSP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875450;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=yEGOy5FtaUeWoFbPekyeaIO7+GUbk8jnXw8p4en0ik8=;
	b=WqVujUS3ekvW5mkZKPcNekK2GS+ED9wolQzbBHp5Pj626xkbxZVb8l+wOmXkDr6I+a28
	 YB4h8heAHfk0sE+hHUofxDOVIp5efJcdXGiRLtxDX/+xDCYO9zfuPhSIsiQp6xujFMS37
	 zsvUwdkJ4XZhfBS50GHx0mA44eio8y/JBAPn8ZrCkSt8NMsy6G2NW7IlOCh1SY6+yyrU3
	 ydqgkQbhPuu/WKtLCxNUrsaMxiU0UGiqvP16xdQWrEZj64xNaq4kczxj3o2ZU6Dweu4sK
	 ALHEK5qxhX7a0QvF3+9cgpuq//2EK+qmk14256Jh0CAgelEhnEA2IBL6P+ViC1lZeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ktavRNcT;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3843B606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3843B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ktavRNcT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=yEGOy5FtaUeWoFbPekyeaIO7+GUbk8jnXw8p4en0ik8=;
	h=Date:From:To:Cc:Subject;
	b=ktavRNcTM+hy4EQbCbufP+cPN93suCP0kDd6oFRSqHjys+OcaX96CLoYgHTP+ixu+
	 XSedAAPqUb4Voufy/0C7Bjv4EROlRa6Nsxfa6nfH/tNNEDe0ldwRBfm+qgA4Y73pfm
	 Uc8VPwCZXfBnyFlneWbv8sihEhHeMo2F0z0h8ROjW4K1apGphMNkocNtH7VzmwCpv5
	 GUiQ+KVje0JoVjz9g7IBA8bYF0ack5i8FnwHGB+uaRmyRGxB52pgzN0/jwYPcC1GHl
	 hKfkDLqIqe7yA7T3GG9RettBNHBIJ8yJob+qph89OPeMCqVJPxQbsl40OyDimENSLu
	 jtUiMEhO89nYQ==
Original-Subject: Issue in man page dsp56k.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002010C.000000006B0AE271.002327B7; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page dsp56k.4
Message-ID: <awricc337Mw6pLsa@meinfjell.helgefjelltest.de>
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

Issue:    http://dsp56k.nocrew.org/ times out - Is this site still current?

"I<linux/include/asm-m68k/dsp56k.h>, I<linux/drivers/char/dsp56k.c>, E<.UR "
"http:\\://dsp56k.nocrew.org/> E<.UE ,> DSP56000/DSP56001 Digital Signal "
"Processor User's Manual"
