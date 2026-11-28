Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875454;
	b=vu4i6RP4zOcSVpVI9gjUCAQ1jeemKUG3N5GzOyDp1lX/me4pBc+0W9TemQafJ2iB1TXG
	 4KLf16DDsK/XWl4Fmm0829Ao6cmmIc/WdAiK6fY7F2bOEDlg3pvqTtOEik0J/clJyoOEv
	 PCjfvcBr1iXDakT5l+v6c1E8khwpG/0A5C1cEAW2xBJesOy86GEfBnRGKhMia3zYis++C
	 dPyBqkU8UDNMqqf2I2QaOfvBW0SxcnW3VNAdhaPQjh1ZMwrGEbUTzlkzmXJ+FH4m9GBic
	 SB61U/mHzUzVYnM635LKszv4ZwFv0e3J1Un4LHUebvwx9OZP+NRCaEsZx68521Cnr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875454;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=ziddI3aWgujt66GRrN2cJOrGeHLd4sbX1qC1g5srpDQ=;
	b=ojWf9rVKwFpkrPtmCgA6vT13OG7TQZQdoQn6Ae6PLqz1MT7HdOpeI5U3Z8OoGcF4Z/dZ
	 yBRGdw1uN9/aMmEG388ST7/gPQ3tTO0ympC+ES7CiN4epILwZ2WBcjaabYU+qpuaFGq3Y
	 kgmcdTVp144Q2pZwFVTLFWbFdi1uW8p1gdChcxeNChr/be1CY/zAj1I95TtZWtt7KFGdz
	 gpVXLbDTjBoA1O4SjD6mAOGYIXmaK4QK0ZOJSeD0UqMoIJTBP7y2fZ4YZSAzj5JwZfSj6
	 X9MaQg+bV4yrKidQ0NGggmC9dli26ys+IJPQa8oO8itmdeW9WlKme6A3mXbse0Am7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b="utBDq+/b";
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052F7606A339
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052F7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=utBDq+/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=ziddI3aWgujt66GRrN2cJOrGeHLd4sbX1qC1g5srpDQ=;
	h=Date:From:To:Cc:Subject;
	b=utBDq+/bgAyO5h0Lagb3j/a9Cx62CPfUUU0qf1LCCiuZRz0y+0K6xEXCAehGTwS1J
	 V4ZIto8ULme6texP32fidwVDoTawKx0ubFKmGHdoeyBnj8fB5Cg9izN3Ju+RESDMJR
	 fsRukueYb9XTRV4e/Um4/Buy00VXvWtxa4XVNvRt/iUIAGXKY+MAc9EavCPAlflNm5
	 8awM3AfdxWUn+uHfGTLPPGF8MMEn9xqZzSxc6/rTlV6R5yaQN0Zr9SxvmYcg6KBHzJ
	 PvrI1OWytlpZIMcIhXfvmyFmQkl0TzSsqPTbgl28bGFMj8WngCe0tbaXJXjY+Xy1Lu
	 bfi0XnkKYS8lg==
Original-Subject: Issue in man page memchr.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021480.000000006B0AE273.00232976; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page memchr.3
Message-ID: <awricyKBXlGhKexS@meinfjell.helgefjelltest.de>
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

Issue:    The string is very brief and unclear, reads like the page describes a certain "search character"

"memchr - memory search character"
