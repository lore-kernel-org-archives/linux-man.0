Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875452;
	b=fnkMIw4Djky9Ssc3koke04ASTD8VeZ2E8Ch0bLipvVb+7Q6/rNbfI7+J5qeVrtGpPPhT
	 smQrXUL9PyQxRBLGpctW8n/gDsEc0Pa9yqapcEpWQP89hXO1DEpt2K8RL1av7P0QCpCTk
	 EX4Zn56Y6pLFxPfmy7HBLNiQBb+SZbgIA9ugcbwDDkxDMSHdHSKFhftNc7QNGnR5GxUHa
	 n94JpiJM/Lyw+xFvnkFV0a8lZjzvZLP4kk6Hp6cv+M+9zpV9ky1jgQnNpHcYOccfg7x3L
	 GPdMZSezJym8S1VVgeUm/CIOFzaL0r/nvNDT0iNJdUpy6MgP7C6mR5ViDh5J/Jpap4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875452;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=ZCVXB5k4Un60Xs2zXeLPpxu+pbGRfT6Jjnwyekvg8KI=;
	b=uQEaBVM3s0H6OQW5Y0QF9B7hodQc5vjACuq76zepQvIZev669fbs/nOrhUuAmIPU3ho7
	 J9uYwEB1pdHuZ9NDHeC+lrdasLwhZfuicb2KF6U5usaJdWBxAEPyJKF0r0/rC9JRhB3BT
	 xTxt1ogr3NEwvs5BnlvwtF0UwZeE4e9RtGEB+zPYBIEQn068CEc1sxp+IPkK5r9WEt7JI
	 0tBgncKtgoqmZ9GyRnp4UfpwwPOmAsOPsU2BBcIzoPD/7F/rlRjIbRzc8fVYQS1SI3oZA
	 dfaQk2X7BJB5vp9A4rBgB/GYugCE5sygpgOZs5e1RIkckxqJZjnV+mpx/f70Hpl4Frw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=FbPBJAx8;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3BC606A321
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3BC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=FbPBJAx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=ZCVXB5k4Un60Xs2zXeLPpxu+pbGRfT6Jjnwyekvg8KI=;
	h=Date:From:To:Cc:Subject;
	b=FbPBJAx8ZZIQ/JP/Tk363GkL5QBpb7JXjB+iEQeOxYpKoXmlIp0uy5E01kiAW5SUQ
	 ymwQ6inxxRTx9Sh4tYqCgVyCHDDsHgN9k2pj4nR8mch8QydM87KCP3qmXCJAe5QyRR
	 Bw3Wl3OT9mwqCYDw5fxQkmPjAyK4k+C2etFsq3oOqxn3eZL/Jr+qC7vxcpPkX7FojV
	 s5QG8FIu5Iy5Y4JJaoxqfSTGvrmRZAHHNDacbzJMrsu5E6b0Cjq40P/IeWQXDQSeuX
	 O1NQ92Y1dhw2VQPr+4N7vyE6DcRplkNVM+jLrDAz7CE9NkwipslrgeOynsRLfx2lr0
	 7SEM4cyWHBoYg==
Original-Subject: Issue in man page General introduction
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000207FA.000000006B0AE272.002328AE; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page General introduction
Message-ID: <awricvsgorfwtvst@meinfjell.helgefjelltest.de>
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


Dear Linux-manpages maintainer,
the manpage-l10n project[1] maintains a large number of translations of
man pages both from a large variety of sources (including Linux
manpages) as well for a large variety of target languages.

During their work translators notice different possible issues in the
original (english) man pages. Sometimes this is a straightforward
typo, sometimes a hard to read sentence, sometimes this is a
convention not held up and sometimes we simply do not understand the
original.

We use several distributions as sources and update regularly (at
least every 2 month). This means we are fairly recent (some
distributions like archlinux also update frequently) but might miss
your latest upstream version once in a while, so the error might be
already fixed. We apologize and ask you to close the issue immediately
if this should be the case, but given the huge volume of projects and
the very limited number of volunteers we are not able to double check
each and every issue.

Secondly we translators see the manpages in the neutral po format,
i.e. converted and harmonized, but not the original source (be it man,
groff, xml or other). So we cannot provide a true patch (where
possible), but only an approximation which you need to convert into
your source format.

Finally the issues I'm reporting have accumulated over time and are
not always discovered by me, so sometimes my description of the
problem my be a bit limited - do not hesitate to ask so we can clarify
them.

I'm now reporting the issues for your project. If future reports
should use another channel, please let me know.

[1] https://manpages-l10n-team.pages.debian.net/manpages-l10n/
