Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875455;
	b=0KFLZEhTpQq11/9Rwj738XF1cejAqcPP+KMppG0mrFbPzvQ/DTApguLxoWKbCbHyQf6U
	 h0BsoESn5hbtEy721TOE34dlw5Wj9lOL+BVwWhjs+xSmd9Ib46Ble/JKlzh5uNq69ldvw
	 ihVId4rnXz+QNx6sSRig/x2AUsXWo9KRpmqcpkYnrKbOF3RnKzE+ITEgSyjN50ERQjyZh
	 T80rw/tZ45Emocf3VjkeP7KR0u16DMSQ4Ryv8g70oT/n4jzzvOkztxqhHGOO3e5CLADHQ
	 0anTtlyZNPtAHgTVl2ho95EF0CKiFpbazAPGrk57e67TKs7Sg4xKXVVhyxcE/rDPl/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875455;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=0JPaciwhpEnR3rKds6G0tDVYLEShbMYIVeyhnXRxMNo=;
	b=whkY6s9TVepr/v9OV+WypWtfVB2K1/2bokAfWWOzPhqC8heIE2j5GcQBDo7SqHhLV5h9
	 gzHz07a9o6Nl1hOOJfM68GPx0+lfZXNoJJvExspm8X/1YVIlIH7evKz59IdfPprGWYJ7q
	 5o6yVKItXnK/Ev/uI24e6Ak5SklSL3WP99yYzcAZWD9TId3XMvxZ3qH1l8huX6Y1mAUMV
	 97ZxZFB8JBEwOt5yF5KIZgfHUs5ZDiCCyB7uG66ZdhHc/XefQgG6n0203w6Ql3dbAjzyH
	 czylXMW6w+e5XtCbzPUXNONAVXFDf/6/h5nBQ4rqdMwC4pqsnoDGciSygdX/QwvelxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=o9kXoO2t;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A63606A339
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A63606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=o9kXoO2t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=0JPaciwhpEnR3rKds6G0tDVYLEShbMYIVeyhnXRxMNo=;
	h=Date:From:To:Cc:Subject;
	b=o9kXoO2t+9PifAegPsKVJRMP4aOiYFwK+IJAmc5kKk8cS2mxAPd3nPVWfkbmPCY1o
	 XwiDgoEf9OpmjVu/DAf9M/JivqFUstgxTjx4qXmKeZAKE7OD9MGWEr70Uu9y4I5oTG
	 y1skmzbyr5ZDEXEHcUrt1JT0FI+u9Ui9SLOUvCfbR1yITENhm/kE69lq3zh3Ejpq6l
	 prhN80cEmbELcc/2pbnTD05OSCsNHCDZaNvpgUMXpS99HzE4XcnU/SbH8hmwguYbHy
	 kimjll+LVNxq8cUIFfa9aujmL49aLkgcHtp1fD762xpXtAiESdPDVSTLQi+IxjCbCD
	 x9unWzZ9vz7kA==
Original-Subject: Issue in man page adjtimex.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000214C9.000000006B0AE273.002329C2; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page adjtimex.2
Message-ID: <awric8_Xn8Wt79Ph@meinfjell.helgefjelltest.de>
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

Issue:    http://www.bipm.org/en/bipm/tai/tai.html no longer works?

"For a complete explanation of TAI and the difference between TAI and UTC, "
"see E<.UR http:\\://www.bipm.org/en/bipm/tai/tai.html> I<BIPM> E<.UE>"
