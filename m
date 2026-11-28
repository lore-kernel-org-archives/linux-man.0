Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875465;
	b=ImCYLE7Z/sjpSfQouClwu1yBI+XZ1yDXxe8W8gK/nNMt9tnGdOpp5D63iYOP0OlRL3nL
	 rN7dnMw30YsC4l3vBUBO1bs0OKWrkFedLICkoArnF2GREYHzIDjlNMwiox10HDAlu3meP
	 GQx72GPXw7yZG4O+2etYnlnID63vUzCVGM9xUzGJ9ws7K1ayX9Fo8cs+FGx/xvE1wCQNr
	 dI9xGGbLrAGYUKAk2eAcuik5ro2XGAWk/eF8zkAnty6C6432TSKx4kwS2z3+Ndq4EdKSw
	 tFkqYKiSW03DkkeiP0r0TdrSI5XDTHwfjjNCvmJ0ieX4sNo+SOcE6Q8n1ihiNhyErpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875465;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=BQFcGvW5D3pXrwG+4LEwo0cKj/B7+rrJRynZElUyFs8=;
	b=Bnz1kLDxp01w1VT2+CSrsM01Z6iT67wFndwSDk0vD1yIB6DEDvV79xkJQm1T7e24d3bL
	 2kzlwSgNALABFSk3WafuXkVA9cDbJtuUgjGTIluS6JkxI1E2DFpGfx25UaX0fhOG2qLKy
	 P0Wnv7wgbYh+XFKVNdO+/bvloEKHlXtQa8viEuvX+DGdxQDOgol6y/W2/hI9efSJxR+DQ
	 B5cnqFuilPCaG5fkDFrr2tzYLvOWKczxjF+HdzTmwo2WeZ7vwttZdr7EFFj5K2y6z+TuX
	 HjLuS0SJtGlHILWp/XSEwtSxE/OMiu0ctk0/Nx4YkGaVSt/7YpbDcHGz5o4RQc3yKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b="HWl/V4kN";
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA50606A336
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA50606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=HWl/V4kN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=BQFcGvW5D3pXrwG+4LEwo0cKj/B7+rrJRynZElUyFs8=;
	h=Date:From:To:Cc:Subject;
	b=HWl/V4kNv+DS6XyOTOF/AgY6qjIP30fhAvKlgV1TJ/yDTGch9R4OKkiI0i5SqSkYe
	 ct45M+cRvZ8cX9jYrqMjLuw3VUG+x+faRFo4vn0SHE+Tf3IsQdL1igPpx3nfXWrVQN
	 WUIzdaIrJgGF3XTC8HknBhgMDoC4F98kuHMUSbJgn0rxmHX9fc7o64CWik8feuksCR
	 prvvA2/p9ieqnxZ7AdppgtWn0ieXLLtr5spueJZViui36HSXNDa2UwLa2dp8kec3OZ
	 qdV+iHROlH1VF+uWFsPJwGi1TUMw7nS1vDHYesfX0hPDdgJef7z1D/MVUuNyyDUYRm
	 Ap6ueWWEdr4Ng==
Original-Subject: Issue in man page suffixes.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021838.000000006B0AE278.00232D4E; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page suffixes.7
Message-ID: <awrieK029NUDDLvp@meinfjell.helgefjelltest.de>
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

Issue:    Why nowrap?

"File compressed using\n"
"B<zstd>(1)\n"
"format"
