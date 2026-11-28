Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875467;
	b=HzpdIKROhcqDTrqdak3ZR8zxq2RL25dE0vW3RLfSwqVRHtOwpVkAePSSkIz4Pzpi0Omr
	 fwevQEKhs+vUe62okKECXnhpBdMGQOOEHeZ/CAV0Trlb6ggv4kuLPHzJ8qvpbpSTBrK6C
	 22AtTzBAY3OYxYwrxOHR1P6IsKeIcz5COQ2aBByI5x7CGcWsYcaY8l1sd4n/7O35F7Wzn
	 +75MP4c731kLgpRAqc8rkIRN5RfaZ4oq6ZbOv1x9535LI3YGzs5VyXC0suxhPtfFwEKd2
	 az7XT5p6kU3kmve8qJE9vLVhuEK+Q4fUvoE+J1fHWXx4KJiIPNkFwnbaL7hhp2RO6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875467;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=HOuyzYU8OXY8AX6pRDTZpnzKd/fo0IdBIUOEHu3Joyo=;
	b=p3bKWoZiIDRyU1+UX4wGSkl6CU8Xtbl+L9j1AYhBDy19Ea9x8VaVXk1JmEApJj53eFMQ
	 PyY/8o/W/f9445ODw5P/JzhCXTTAjDpC+mz8sCbgTrP+uOay57N8FN/zngNfu2jkCjI3k
	 L4opUKHjQ00krh0Kj9kFb37QMluAjWF5+08Q8w0u2abygWA6Dpmp3BaKncmm9D4D7Kp+c
	 FK+Tpb7GtCMyX9uDOAr51oHaq053XNPVkF/fMcPmHIwN+i+r0MFRHHOiDSve6HeGHeaKM
	 6RDezrSobrI1XwDDitI+VN+uOM4hfvmdi7BnMy9baZwxjkVEm4x8vj3pBmA+1UfLMQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Vi+++M2t;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5715606A336
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5715606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Vi+++M2t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=HOuyzYU8OXY8AX6pRDTZpnzKd/fo0IdBIUOEHu3Joyo=;
	h=Date:From:To:Cc:Subject;
	b=Vi+++M2tlXKzMrYtDk65Bkcsc0btEOHQgImomPXZ4jQZLN9w0aLWCc5c3nZJCCOcL
	 lZddHs+6OF04RDnHGWgx+qFDePNUIoshqRkejZtTC1sL0aHG9yNgK/+x/PJU0XHZ9P
	 ujk9o7Zrdygg2uadcidXKsnK701bRBo7MwvhKJ0TViYqAX1iAjay0yJ6l/KWgvTmux
	 vrNmYgIGarkL+XxVlpQFv/WRGvlXncPsWWsuxQvwLxwtCN1QsDgy1CZ/6Tl5GDarpe
	 mp5r32Ogg1+iLyeL44vflv/hXwwiCVlwqNPUvAZWp51M931ly9LG1dQgh8lgeRf1Lx
	 Zr3c9FC9ebsgw==
Original-Subject: Issue in man page console_codes.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002185B.000000006B0AE279.00232E05; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page console_codes.4
Message-ID: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>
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

Issue:    Why hard line wrapping?

"Set screen blank timeout to\n"
"I<n>\n"
"minutes."

"Set icon name and window title to\n"
"I<txt>."

"Change log file to\n"
"I<name>\n"
"(normally disabled by a compile-time option)."

"Set font to \\f[I]fn\\fR\n"
"(the escape code is normally disabled;\n"
"see \"allowFontOps\" in\n"
"B<xterm>(1))."

"Cursor to lower left corner of screen (if enabled\n"
"by\n"
"B<xterm>(1)'s\n"
"B<hpLowerleftBugCompat>\n"
"resource)."
