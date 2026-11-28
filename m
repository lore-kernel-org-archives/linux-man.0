Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875465;
	b=JM3nttAYPFYNVeblDNlRRkyTdGYmKjGaImPRX2xs2Vu7XM0RNAPL9kkHL+V5ABIGT30Q
	 u2dbPX+0Lzmg923lkVdUazjY3P+JfHUyAYLS38ScABkRLHb0DiwTGYt+wxDP9KO+M+5Yj
	 5b15mSDw7uA/mull2MUDckZEl70RlQn6UwXPraV62tibt2AcHmhhXrL6zHcAp4qZxE62A
	 niXzYdZ4X0gDt/wyJcqZbVbi1hkroFG+9/SARdHopstRmjqGSouB8kcIvXyeGl2lA9S2y
	 GWy7i1HWq27iXOLnbhp6o2v48J3il3tAKiU3b6pKR52zHr0ZKGbeqstuh6FPRWNfbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875465;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=FOW/eOUsM/gHuhxpOdMWJczKyIXZ16M+p1hE9Eg6Wtg=;
	b=WJA9005x8rtTyS64+Rwoh24QTp/R/Y/TtE3ME9FJj6tVpL07bvTUUlx2Pd+WYtcWIZ3l
	 kywbdn4FfwT0tGAHPXfXkmnyQLRf/4z45Q61B/FAL+hMPp7UsTTUNZybjRnumWhJnD4kg
	 pNe43t6+z5tR1Qj8Wax/by60Dk9YUs7uiXuOEKcOu1fUI0ak0cXgzXD/yIONWcRluIAXi
	 6LwQiN5iTd5lBlUfCAnIkOu+ppPoCSTPYozK6unSEzprR+of5Vbwmbrv9WjSL2B5aEas6
	 jiQD757MM3KkpeGjwDXfeu/VJ/EWtOl91xyBer/2sXBJDO3pPl0Edc9MvRmVTn0dGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JFwCwWRw;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EBD606A33B
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EBD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JFwCwWRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=FOW/eOUsM/gHuhxpOdMWJczKyIXZ16M+p1hE9Eg6Wtg=;
	h=Date:From:To:Cc:Subject;
	b=JFwCwWRwCW2x8M2b0KfIMbxyygI09YKfu4F/VNCqy1OPplMr/3CfLkta9Jf+BZ74w
	 QWNd1qGmPMrokYfQbLhxar62uzNSAW6Te7MqlYNGfLmYYXVv7x2UaE80WNwTSv21Vu
	 3stE+MqWKGgg9hWDMhXrRG0aRJQBQkOG8cRXkmJuAJDxmZjrPJHKPR2qLpybefRauM
	 qdkR6IDMlpEr8Wy/DT+8wM1ddbm5bB08a6CVOZqAovaOwF0pSPvIravu0s45nDQfbN
	 qWJTh37zt/onfhic3PZV3E3XejkBBtopJAlVftGFdfJnPRhaWtEdkcfS96sqSfsM2F
	 n2iLXgqoxyzkw==
Original-Subject: Issue in man page tunables.conf.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021840.000000006B0AE278.00232D86; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page tunables.conf.5
Message-ID: <awrieHckKDsr0dBc@meinfjell.helgefjelltest.de>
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

Issue:    each processes → each process    (or „all processes“)

"Each line may include zero or more keywords or symbols at the beginning, "
"which affect how each tunable affects each processes.  The keywords must be "
"separated by whitespace, but the symbols need not be."
