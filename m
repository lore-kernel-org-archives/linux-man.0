Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875450;
	b=lCphyCUtb9EYzHrvuGGhT7/jh/BZIF44XEZszngkGV/gKC2j+gp9ThbnpoYllMTC3/rO
	 zML56+fGEA5rB1bWElNdbuJWxyUSAC9MIocJp2T4awIbpM4pb83Opy0++xSe7UxTLu5O5
	 X5c2l/dsguHvzgZqxxDs2aOm/g/7b5tbQyI2Xlg5rzqjpDuHb2MuD6lT9nI2BYLysI+72
	 splJsLWaL+ICNjBBVTwSA6HC5POrnTPAgnUQZcjRPaNiMhwn4kWcSMCWFQIxvXn8slH2+
	 lrpc22dIq2fZvgRTdHXHioSEC7zQzZDDj2nMRBBYJnSizBYDXsUVgKxv0gKUyd6xnQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875450;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=PNCXaTxAtlUZsd059W7+JBq7q7why0QoE11gHhJZhFo=;
	b=l496QtjKtMtKUC1F8WzjJ/GVTXgxeSVwg1SRL1fEoMT5JlxRETM2nyxKS+fQHBDneQFX
	 Vx7YiZw2ebTwLwJy/g2uYdikelc5djEBn2aheBU+PH1jN245RznJlys3DAXzx0rSWWg8C
	 CNIyv+drxtipPMEy7DquZSvezu3NVO+HiXr5DTv+Mc0qYBnuMvASe6yb6dECAmmwjDokA
	 qgDEHG546CWsWs57tILCElwWTb1oC4k1MA09v/fiDXOU85/rlg0j1nlRnzMX9WCUl+Kpf
	 e0JL1sOfBUS6aMDNNYVhrvY/JVgLp9P+p37MBnI68yT3mn3LyNm7Oj5BO3mKhZrdVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Ql057pCx;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3851B606A321
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3851B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Ql057pCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=PNCXaTxAtlUZsd059W7+JBq7q7why0QoE11gHhJZhFo=;
	h=Date:From:To:Cc:Subject;
	b=Ql057pCxT+D5EZkb3CShWAB+rPkSUJk4/PIGV/k6lshvidYhdV+X4FSgFi0EPVQpy
	 CfDckkNy96bGpG2yFdJtEovZdPC0qyALXkJSeXg/Nbfs2H8nahYlbCXN1LRjrPTXB7
	 vDmD3lSvydH6JlkRrpV1HlugbahyOZ8/cGDUuDe5uhgW5PdwaZWLd2UheMhhoO52Bo
	 tV/ZKR2P4UI3+zJ471DRZDwre7TKWU1Wo80vy5deeFKLhrDHcYEGRxd2iQYTzPUOep
	 903GkVCI+N/iLQwVeVbHUG7GruCh42XjJbiwDe2QdliCIrNG+0lIYuIXxQFZGclxyt
	 Z4AdIHh9Qf+wA==
Original-Subject: Issue in man page fclose.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002038F.000000006B0AE271.002327D5; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page fclose.3
Message-ID: <awricU6E_acJaqio@meinfjell.helgefjelltest.de>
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

Issue:    behaviour → behavior  (according man-pages(7) american English is used)

"The behaviour of B<fclose>()  is undefined if the I<stream> parameter is an "
"illegal pointer, or is a descriptor already passed to a previous invocation "
"of B<fclose>()."
