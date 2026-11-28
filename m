Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875453;
	b=aYNidygId+yHsX6OELjOuSHG9UPtvhb2n2nLQQaxXqsHnQ2WFvuC6i9dnOHRbbrqElpK
	 B/w0Fnbw3QuFwjVemWKcaTw0eETI76bk/wNGSleTu7I0TPh8U7xhPJv1zHuYs04vxLieA
	 PAIw8RF/7oErOTXfdb1Pbn9ldw3vL7+6PSZu2OYcLSS7GwXTvPF0SZLtaUFJUQ2Hqf3zh
	 rU692sOYMEmp/8mIkHxqlbVrbv2o6DuX9sEq+xKg8ZMDHCMNM/J9racEY3j4oAfjYpQ7v
	 hW2/4TKWrhxSpWaOCJxm7EZ/tm9lY6lNHUMcfi9vPgs9iG5bPKzejCxYF1P9Ye9O/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875453;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=jz1KYA4uyCkA4d0UcVgdXmSalzXLpnzHv0j6TkLFDIE=;
	b=R2/OfQ19mjN/LTyuAiSjB5vYSjgyVVOoApfyJGj2pyPa52SBw4pi7ABqsAfIt0CAAJnL
	 PfbUHztt3Ommc0789nkPBPZR3T6bm4LyoO6Wk4og/39wbIq4HOQmqeI21k33pr2XjOCP6
	 b2jRT+tf3kp+QSGHL8nvDovu+ipIZia+bxTsioNA5f8nB7OjyBSII64yZU3IcKmKcFGyN
	 okonF2QaWyuHUNf0LT7buyP/cG93KA7rz3MRheHEfbPaAB5nPt+fUO3JEFPIcBvVR2kTo
	 LcOb6TQb3LQ8H31BRuBo8UYgiFRTx5houIe17q7lssg28Q2aVt9HySTM9x8WrWpb61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ChvC2qvr;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB57C606A338
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB57C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ChvC2qvr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=jz1KYA4uyCkA4d0UcVgdXmSalzXLpnzHv0j6TkLFDIE=;
	h=Date:From:To:Cc:Subject;
	b=ChvC2qvrWHT5Fng1w68xlVLhdKsXLfylQwqym/UZHRMLaNb0QxU6ogVX/MbNmWeED
	 YnfEijjStDNyWQj4B4lty2dzqWT5b/GIbhpDygcASg2r7q1xe7xhHzfLiAc3CXG6IY
	 wtW9DfFh7vYx8eqSeB9AXrWOXcNZ/1HjWD8YTXNPF45fcgEoWTS4uSuqxfcgd9Gztu
	 KUjcZZkmX8cPQ+nVZenFiNRa+hx6/mReqH5QrbVZQ39IrpiNN9SDmdW5AISI5Pqni6
	 oZ/2WahCLyuxZu0/cU+WXBXnzNv+gGfuldT+ftOImds5pedP3bXL6ZcQ8zKRzDvUOE
	 va06aRuwtnBcw==
Original-Subject: Issue in man page ld.so.conf.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000020F0F.000000006B0AE273.00232912; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page ld.so.conf.5
Message-ID: <awric3lbASx3Z_OO@meinfjell.helgefjelltest.de>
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

Issue:     B</etc/ld.so.conf> → I</etc/ld.so.conf>

msgid "B</etc/ld.so.conf>\n"
