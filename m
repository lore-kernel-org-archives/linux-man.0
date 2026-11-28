Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875453;
	b=oIGuCMgieJxe75fqsrdm6kHICDzyxlbVdUGrBrb6g4tUtXzaLddzrKh6FbUfTFVMk+CZ
	 keZk3a75JhIW78kU3hgMdvWdp7ngymh0qvSgZVwWu+IKczk5Hb4AVg4uBHHuPAuK1JuNu
	 gJ331LMHHoxffT4BTEQ7E2Qc7XX74eYBjpvIR0xqMWgdOLQhRtvMZ+2bcXfrVo7AeX/Rd
	 KjP0Ak4Wwjx1Ddq1cI+cmar2NPmEQf7V8eM4KxhgSOvNWq3EZBlVWnBREoAaerU2qoQ+z
	 DXxNWVhmLeb/5rXhhSL03WeXLfbRs6W8hO+Rbu8N5OeNyOKObaacdRcWU/us2jMYtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875453;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=SEWA/ygSrtbOx9KU3r/qDpFZCdxd1mroDKqSvpckYF8=;
	b=XE1vigTwVuvG5c0MIgvTtMZ5VhjxwlrM/4VsMS8vTEZNZ1uTa8C0Vx6hP1roSYiIArI1
	 Xcckxz68wgGx3sAf/4c3+NsMBioYyjIpn1kjjSmB0KI1roeJOAT8rZH0plErZBlTavIiU
	 EbCH9l4qnrSiRXLqteuvAT6ZHM4lsfxg0NSPKwK5wSo8JDxzS+KL0+PnS623mE2CTUl28
	 zCcu1ooaKtq3mwPO68huN4dQvudx/UB844yeyF7AHPk2A50jZ2VEgPgie7jSCi6MUqlWz
	 XCDtlqs0ftFhqQ4lFQH+40mxIKvRQ1LfDsSkb5Pse58fQXuDVrDcY1dDTZrEVrPXutA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XDuNGsW1;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED703606A33A
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED703606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XDuNGsW1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=SEWA/ygSrtbOx9KU3r/qDpFZCdxd1mroDKqSvpckYF8=;
	h=Date:From:To:Cc:Subject;
	b=XDuNGsW101tyvZLjq3xl4hNEr/KzIbq+2mX2tE/wamVxB6jVPBbwZqHIy0JLonTiW
	 IWY4Z0VWazXtrXsL1bU3iQ9jxi5lSMnKPMG7PcKCdRK+yMvYEf9IWWirplP0ERsKEM
	 jXiACvTfBwuzuLynzeLyM83DQ784ovttOspHlfGzZ5idsqubkmrjD6xszOA0rWZ49M
	 8jru35UjeBln2tSspYrad70lAprk0LehK1o45mFC/VWKGlANBa6RxfSayL3troSwSr
	 us/rwkgZH7Kq3+NNi0uPzyJxFxih28vks8M2C+43LZ62+wtO0i2Q80DkQUrHhP4h6y
	 25YihRmbbG4yw==
Original-Subject: Issue in man page libc.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002111E.000000006B0AE273.0023292B; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page libc.7
Message-ID: <awricxUcJV2RHHp-@meinfjell.helgefjelltest.de>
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

"By far the most widely used C library on Linux is the E<.UR http:\\://"
"www.gnu.org\\:/software\\:/libc/> GNU C Library E<.UE ,> often referred to "
"as I<glibc>.  This is the C library that is nowadays used in all major Linux "
"distributions.  It is also the C library whose details are documented in the "
"relevant pages of the I<man-pages> project (primarily in Section 3 of the "
"manual).  Documentation of glibc is also available in the glibc manual, "
"available via the command I<info libc>.  Release 1.0 of glibc was made in "
"September 1992.  (There were earlier 0.x releases.)  The next major release "
"of glibc was 2.0, at the beginning of 1997."
