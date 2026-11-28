Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875463;
	b=SF54rJtjjH9LC+kd+KNje+9+WfpnEV3KgUQjCIwcmJZIGoIYgbRwiD+FYrQqksJ+U166
	 soANflrkxZGfTl8Yl9yMT5stUqbOaUUa4KbDWQul2x5ltF2wBLij8fMZSM7GfeIqvvXBS
	 Horr1TVrQ7ORdwPoZ+D7zlRJqGSrxOpajl1E5+Htn0qw9E1+9x236oTyFsd5fn3+ypvr5
	 VawtqucDbcmL1yhJgQ9fpZKy02PGurypgUrnMpNCsFsv1rZKRHaNF4DU2bLGJlqp+MKax
	 TEivnrziRGFdQzuQHEb8LamEMUxFkh+Gp4ieJB+BCj5s7Ig2b6g9x2F3sAfZe/XzXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875463;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=Q3/yATK50soPLsb1ULTahGgyIq0sfCnE4QanWqyuqVc=;
	b=hRVDb2Lp/9AA2WTPVR0xbA5p/kxKaUrRFs+q1XvKpCyWMs39fbxJYh9RtuhkclJVRU0w
	 mcwyw4VhjvdoAdEHBjNdTzqrfeUpMT1/If2LhhOH1AL3ZnGEUbk2J+4ktxz4OMoqSwkj+
	 596FICJJ0JKP6vQiDk9YR3A0PoxJ8ZvCbAV4E5vrjYqlIyrDh6ouJm1jG0d2nTIY3nnmr
	 eDnN2TGjWz9p3lafHL4IrlcsF4Gt4fWC3foDr5HmsMNPy+2Ahn6Lp9ndauga995xMcNMr
	 6fHr+/G9qIbDe6wwD5wdcpg9id0fiG3ifkDFUa8nNYRSiN3l6uYjZANg/fNf+uIqu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=NLICWC6L;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C343606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C343606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=NLICWC6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=Q3/yATK50soPLsb1ULTahGgyIq0sfCnE4QanWqyuqVc=;
	h=Date:From:To:Cc:Subject;
	b=NLICWC6LwZemdCnQdLBr2oHRmUJsPVQ2Rof4k8JqoXPYm+kuQ3glLgxui+jAaRmUr
	 N04L24KTcpbd9wLDHInYnbmFt4acgzVsybjTGaJpHuSFj8P44sJ80MTScEQ/NuNxEQ
	 IIsMbeGwU0RhIS2ca9oqHILXRNxiPnJ4doEqlJw9yY00vgpldKz+f95yvNxyynG51D
	 BcZ76g918jk0EG8A4japP5u6b1T850pcCWM04Xd5HR61sG2X/fN/j2Eg870rzEJWgK
	 FNgpP1yOpdcY8unALTVscIfpU7oNqGmKIOck1RPI/++45iqe74RcJ1gxRCj1MWFrvD
	 KrrBHxcR5g7GQ==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000217FF.000000006B0AE277.00232C97; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid3Fa1fLkC7Fu@meinfjell.helgefjelltest.de>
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

Issue 1:  First URL: http → https
Issue 2:  Second URL: The requested URL was not found on this server.

"This was a 2001 revision and consolidation of the POSIX.1, POSIX.2, and SUS "
"standards into a single document, conducted under the auspices of the Austin "
"Group E<.UR http:\\://www.opengroup.org\\:/austin/> E<.UE .> The standard is "
"available online at E<.UR http:\\://www.unix.org\\:/version3/> E<.UE .>"
