Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379671;
	b=vlAbjH1ckUGHOUoAhRrCgeydgXVpGL3dn2TnEPNZOVtcSijH1YJaabJN8D+wVFlfd0mj
	 kTwYR64p5pM+2VfcfD18GRt6qtERiZfTXpGkBs2X59yl+Y3HbPT+guSq44MA2SndEL1KA
	 Okg4vL1OPS8AjMkqHQCV5JRZXgWcgiAnpTft8ud8FkxIpzylD0Ovqh7ku/qV/9DciK0HZ
	 FPVkAbjoxNbmxR5/Bl7ApJ2WcpJ2ZmRN/Ty7qmVZMEzrvkTCzdG3eGK6VjvZsJavEsZRB
	 G94Scb/mWK9kB2JnVNkYrpVMLfAc+YCKJXNyMk9HIohuGAmHkc28twVgxKBU4kB9XcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 In-Reply-To:References;
	bh=YnpjBkPd7bDvY43zU9QNWON7/v4xbLh5Lpsw4p3yNmc=;
	b=GqN4MJZY92CDOolL+ACH7Fo5YGbs9YhbEQzqcJblWaqJ3uPnis5ECsZ3ChhymLABii/R
	 GnH5P9N/wz+4EOxOU9vtxTa+TnVhotmnB4weT6pywyEu45rsjwTZ2dGFJNbnVhncV8yeZ
	 0xmTZ8Z/rwBN6WfR0in1UPuxAEhZ/oRm65gihAoZSZiZSaDxxk/vnr/+/ulPbuKZzxFUO
	 ubuOsBSPJeRA2waysZsUBBjHzHSRLZHDWPJ3kLtSdfypZiEiFP/Pk2Rd1qgBm4TooWI19
	 K78sS/Ox6QPv3/x58yP8X3Kx44W5GRzfrnjTXz/tGL0sQfbAuleUlIuIsmTNRzmfVKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WQ/u+K1w";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1FE606A31D
	for <linux-man@vger.kernel.org>; Wed, 16 Dec 2026 00:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQ/u+K1w
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ade1de0b4so12844911cf.3
        for <linux-man@vger.kernel.org>; Tue, 15 Dec 2026 16:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379670; x=1797984470; darn=vger.kernel.org;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:subject:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnpjBkPd7bDvY43zU9QNWON7/v4xbLh5Lpsw4p3yNmc=;
        b=WQ/u+K1wJAPJ+nF8QV2q4q3BOFLxoJWBRtanO4darl23W22tFbSh/TjY4kIALaZgSu
         xI59Ni1pkV/gtXFjlPpf+f3c8UEIehWBTMbwkirdbijM9xbvT1KHiZ5iVoDYgZ4MCbzx
         phzD3ph3NtFLKoYmp9xjxxPwgO8zG44vnLf3/gZTe+ONbEi9nXhj5nJ0dT0eOnaM07qM
         GP2Ybh8eHs2y2kxhNlOd5WwqRr+lZ366STdJWZhLZWkqHLjaXxIp6C96DnpghjxuCDyU
         p2N+wcb+WKz4tNXbfew5apJxf7GrA3plcU22dkztY2MLjlbj0XudpsIRfH/Gnk/DBUMb
         lbgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379670; x=1797984470;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnpjBkPd7bDvY43zU9QNWON7/v4xbLh5Lpsw4p3yNmc=;
        b=V1KJg4yDjTZKgk/U55O08/qJv5ubOd+TipH2YITg/YfLpAt2w0XP0n0Nzy/qOlV9Ve
         ePoHyAPxVMnpviZfEWZ8WtyDVYoP1lrpchKGwwZq2OGedEQmftaowVv8jHBhThcctcMs
         qXQc57MGnF5DgKfeDKoNf4hTvb3Yvkxhu4tPc/NFIBZQfwWJ9cP07gPz+LzO2bwEcUb6
         N1g8OhB1L1W0/jnfCw2vDPYy6soWCp49EzEWdjodUuXwFiCRWwOLzhU5OXKYCvMh0rwD
         WaHMs9+K4NlG3bl1jFIAy/YxVQtes1Q31qM7dBTN3bCZfJ1MtIVmLrtYwjxprpnJJaS4
         TmAA==
X-Gm-Message-State: AB4q+uFL2dd/jlpApnIc1tGb8JJtVgr5UOiwhNoQIZ/qaQdovkgyVieX
	6lTjMUb+fg+ZQEvgzoywQfyIsi+2Z/vzlU3GkMazTz8OLRvlLyUqEHO7rJyhYFQOp/k=
X-Gm-Gg: AZFdTZfzx1dC+YQ1LAslQHQt48brHf+CK4Igm6tI6UQz+Cf07rqeQEhokEE10ym7nv4
	cmxs7vCJdRpOp4U+39T6MTkbfjHnIqVInpFT7l2gt2Q3OEQMd+VpAFVz8fr4NUpxf59hGWdPDJi
	H1cZ3mT0OzqtZp4v9KmbmzgnBrHIFgS7c7t3JIDJMxHI9PR3H/TGTtuV+RcWhwybzpXAyYsxOPf
	NDpshU98FOUJM1GicObVy5j91SwWFLAiitZNDML6b5rVv62CL8V6RCNbndSqR38/V3vgh/+LYRs
	Tg+3U2PhIVgSpRqfwPMgD/OZ+MczNVVKPhhZNh/iSd5lMXPqR8iTwfQN/J+UyD7zJL6n6Ykk5DB
	1ey7+tpbNHh+L+aMNmbNc5WtKl7cLsi+lyLbwJSZVmXM3isD67xvy6FwG8Zw6OyGSbrcXYC7EOq
	4pkrFveDUa0UEB/i0ma3m8pnCq3vrHF101J7lIB1paHXFzWaGVInHF23d3mRDEDo1ujbjKCPb8L
	Q/anNiOmnJUrrODKCNJoYZ1NpZOBX6UIOkUARp+/zPCOCFZf+4IupS7TrDkeln0TXrUm6Sfg5K1
	/GTNA9DVnei7iOkFg03/gP3v1eAoQc8VzpD657bSG/BHiJnziCZe61t3o9/mvh2Xn4gr77rgGwK
	Ir6P3laEhNBKi8kSzNZs9G6bV6BL+rd5OWGps5Jz2
X-Received: by 2002:ac8:5dd1:0:b0:535:a5fc:3b53 with SMTP id d75a77b69052e-5603de1fedamr20532811cf.63.1797379670059;
        Tue, 15 Dec 2026 16:07:50 -0800 (PST)
Received: from gmail.com ([2a02:4780:2b:1671:0:211d:dc44:1])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm6859621cf.2.2026.12.15.16.07.49
        for <linux-man@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:07:49 -0800 (PST)
Date: Wed, 16 Dec 2026 05:07:49 +0500
From: "Paul Shatyor" <paulshatyor@gmail.com>
To: <linux-man@vger.kernel.org>
Subject: Re: Quick note: Brand mentions for your business
Message-ID: <f0a56cd5de6785773603685d@gmail.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
In-Reply-To: <b08be9af44d99c9ad0711177@gmail.com>
References: <b08be9af44d99c9ad0711177@gmail.com>

Hello,

I wanted to touch base again about my previous message. Are you working on getting more links to your site right now?

Warm regards,

