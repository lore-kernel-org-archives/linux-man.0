Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875458;
	b=Oa6MCeU6UOpgBgn/OMeR2igyTvn4HP8ImWSSt8i6enn+6FgoY9VSFMBpqODdTcY1D3gk
	 onBsKwxI8Rcz0OsghkkR+DYOB5PVNEhXeZwW0a/wwZ/ho0vJY7FVEEhzxvP2mXZL7KylN
	 mw+2dtGFsLqGfAEekR0EoMKzMohf/NGohXAmy9wLgjlhAeRvYosTUJ0Q8H0s4WfiASjAA
	 h9HbDbIqEfpBzfOEgwLiWrEURfDpPCne8XcVox1OlynEPQCNzLNQn0PnvMp7U8ehhTK7k
	 2CMKOHx9J7P+rDp1wwySfUdsdEeHcASBDhEtFfuO8Kg2Xqrif2TP8PtH0MswDDiyCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875458;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=sj61/ElbgWJv60TjM08EzYrKqkm1kep1EeDd5eIefoY=;
	b=FCyu2GEpomu+7vm4Fjb9Xu+kPSMdX0jJ8JSTKUI+7Y3oTko9S0jTpj3up6yp0czm7Tif
	 iI0dgPFwDuw2fFGF1E6ICSRcWax0hoehbZyTW8s6smw0ZTyFoI1ZVGxhDp0pK2poovbhe
	 4xDZ/QRkJFSskq4my2gT26w5UQ1jfPbxE9Ki/BP5QRWTm74Z7wlLViUh0DMuPFEI+77kX
	 CnZrtpTcP+ar8LWwV1qZD/oNATySJuatg+zHv9irMWNJT7crYhsANfBHFOi94OxyxeLQG
	 BjL/9Q+0fyoZTth6vCGHtAbB937O0y0wGsBR+7DCR/drl6EyzeyL70AZDl3+8NzT5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=QBflkKLp;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6D3606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=QBflkKLp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=sj61/ElbgWJv60TjM08EzYrKqkm1kep1EeDd5eIefoY=;
	h=Date:From:To:Cc:Subject;
	b=QBflkKLpbnIhRHK2PygYTJWR5fm2fXqiEniiS9XIYyO1NQgQdK77CTJAEf2K12ko/
	 qQWHMaPOqoZ55BEndWxgKpIYsXtWWILpAAzuxLpYXUDDEUSW54EzAs4natmJDKVkFS
	 4fNF1zyA5yzY7mJzwgS+LmWMK3OFiW23tD0fb2v+4OwJ6JYyW0f/OR4x0hR5goQM5a
	 5nPDUR5oj/9UyIj5N9lNFvHMSbQHQqxhAV1XSV++6BQM9y0/k+HrtNgikeH0uBi4pY
	 22uMGTXMK5kUIx8lSxAOFQYUQiZtUoPGWcj7ski1Oibe2tKG0UIKjVZ1oGGmD9dEuz
	 cl69UKK9Xqc8Q==
Original-Subject: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021630.000000006B0AE275.00232ABC; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <awridWM8KwaHmSgU@meinfjell.helgefjelltest.de>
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

Issue:    cmodx.c → I<cmodx.c>

"Program source: cmodx.c"
