Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875466;
	b=a6neS5GZnPzk4eexqitwVuadFbT1zc0A1gMpX0IYF5j7Gp8TgjRdBZeocr9QYVPwIoFo
	 p7IqRnOotLg65sGcr/fcDHAGA/ixjzL/AMJvMB4RhjRvHHFp7BrlV7RESggb2Qwi91sfU
	 uR9nmqBrpdBayE7MowYvm95GOdrx7vYqH3UDjeZk2bbPwBq4qDdg7zwrUc65ewih5bvGK
	 FN+hARRiXT1JDOFXPJTjraTdJkp7l6yL1w6fE/dFCzy4j4+c4WnfmGbclx3FzgB7YMB4o
	 p5BFFbKxxErSc0PwwPm9tim87k8nIdU0qg7MESa/+jTvqO43gK1qVOs+SPLeAAfeAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875466;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=HEPQmsCAoXy6IWm+6wsjfs8n+XiKQfSG1choqzbO84E=;
	b=OkqnYqrYcUdY77ch/vEnilHVDwsIYs4PZPRah2NuSU4EAAzE+6JeyGSPHh900WiojJxB
	 AShao32iw1lDAyjeHniSjV9MkELoT6AVRXlfYXKItaE0DI1zcK0jZsU/GrSCJ77jhbnw0
	 K/1530pw+pJSeq1cTQUEgdl/UtzuyR4TZ0zVJW9wHn1V/3bqG0CC3F2b8y64xdPMh1Bxr
	 GoXoJ02GHTbJXtCPI50GkjXT1rxrZbdLtoKskee0IXJRxUglWuL3psuGScyRLuVerKmXV
	 0lHCDJCdIf2yXYKQ2Y5kiTc9M7syL6AABWj7yVuWNJIWe5AVs8l/PKGpaMPU2jF6cYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ERhwN9ki;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7279606A334
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7279606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ERhwN9ki
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=HEPQmsCAoXy6IWm+6wsjfs8n+XiKQfSG1choqzbO84E=;
	h=Date:From:To:Cc:Subject;
	b=ERhwN9kiZ8JcenzBZQ2byi2y05FSXbHp1iq2cg8fL4/6+vPkpBDbsohYauMJ2NeQs
	 p4w9ukAlseZ4Ot8Kjlk41OuWh4I2VTc6OXROEzudZUeIXiOsIBGKd1bbzV4y5revRN
	 iBAxd7coSWU1Hjs2m5Xlb3Epu/N+dMlwynCtnr/bwOfLYFl/50891OUIAFn7UPn8+l
	 iRHuk1hgjowURJtBmD0WhqsQ+awpqr4OfubMJeWC8nT/5QE9oKy8QCb1JQ5jys7Yui
	 FRxHrxPbJ62DQN8Rcw3hvOL4I0XXToa7NuOoXrQ/++8Q11auPRZ93i8eqGC/OG+DIW
	 8oZ02AQYpboRQ==
Original-Subject: Issue in man page user_namespaces.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002184F.000000006B0AE279.00232DB8; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page user_namespaces.7
Message-ID: <awrieTLPV6Jprhzb@meinfjell.helgefjelltest.de>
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

Issue:    I<wchar_t>(3type) → B<wchar_t>(3type)

"I<wint_t> is a type used in functions that work with wide characters.  It is "
"capable of storing any valid I<wchar_t>(3type)  or B<WEOF>.  It is an "
"integer type."
