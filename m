Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141114;
	b=sUbqcEJ50lvOLIHcVgTyzTG0+dcdSSZDLFUXg1nqNSi6SHpuUlOcmbZVbrEqlc+V/5Ar
	 R8qTw0tnXEa5j6avMtjGGA76isNiaXJTC5K6zoFZittyKqPSeQOMOPOiYRFE8gSkXQOFK
	 H2CoHpwMVNhd8PGZPAQIN++GVIWDeiYE1XpQM8m10kWB0y9yancPo5W+KDC/JyjLY787o
	 mMDh6K8Oox20mIiQ8lwBD2SydfMgmsWk8QDQcZ+nxJpfuKbd0THj2zJsQHII+9UDVbeMX
	 I5yKljg5Iov/H1dJmzdSyl6FJcD8+lzK1QH8q4Y42iWAzpkQduQPGsuKpKYV1ErSMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k5lb1k5q1zzg6OwoZpA+7l12EwQuErjkHF2nHc1pn8E=;
	b=hvPTD1KEYff/2mtZ61WgkNCBW7DPKTcQLwkteGK7ein4Eviz34OQ2LfvGEMaCtEtK1Yi
	 E+RQ/Tmjz9dRheDiDyMn99RylorhZYp2AAua1OlcL/Whad6WMS4ZXNd2UejgppyVHXyWc
	 0EFh9OE29uKH6J3VMiTYfSx0Bmkpj0fkVvrC9vGWr9ELXexeSC8YAyIVtForzIsyDwuJq
	 Ue+U5Oge5i+WTPPDntJXCP6NeysMNFxYHg1WbmrrzqowUHLnm7RKnmYaQH43vQmIw+569
	 6dGjEkc9iT6Rr9cs9crZsipAdShcb9ly+55wZY6/C0pNx5QP7qrGRqgaZK4yOkW5n5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lp+eu3FO;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3673A606A322
	for <linux-man@vger.kernel.org>; Tue,  1 Dec 2026 16:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3673A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lp+eu3FO
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so106906657b3.2
        for <linux-man@vger.kernel.org>; Tue, 01 Dec 2026 08:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141113; x=1796745913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5lb1k5q1zzg6OwoZpA+7l12EwQuErjkHF2nHc1pn8E=;
        b=Lp+eu3FOfWnPoLVH942IrV2PxFFM9GQb03OUV8gu8aRnS3zTVCRoD1D0JgYiVwNvG/
         6tPkzHfWDN82GFhOs8irUrL+N1CR0q8HdN6BhKvi2nIaiQMzEUDwHYF9Yz0v+/N0n48k
         NbZ+N1/tItjdtgtsQDZbfHlMIXtjVKeqAqLMjruUGNqzQZRqsg1t1Tl2Zj+w4iWIvd0j
         8WPXaLtnthRlcSMdj7IyPhiZcNDAda8ygWdHQHKDSKmH/k849ASIJKdK10oN2cD6U9MR
         VHF32OjkiVf0k+QYMnJsjnU4qGMtC3WJMikt4X7BeHem0a2Riy6PamlT8KrXbJ6KLMkK
         N6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141113; x=1796745913;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5lb1k5q1zzg6OwoZpA+7l12EwQuErjkHF2nHc1pn8E=;
        b=tkAICJYY33qv5Q0lO+uj5ckXkvGyaEJGQpVAimdsAXFnXh+FFTD6IBvgAs6wmPxJej
         gMBGC65mQbA3/meLQBiyS+in4i8l5sP5IfGj75YZBwPSP/0F5a8sPhKCEAIwXEVZ460I
         T2c0Q3OWyboBLcVtGAAVJB5tM/tt+yM5k2IOlJ3XeWwVtcgjboorZDr+GDXQ0fznTXwk
         T1u9UrDpR1VKIwMVMPCNPrqXCvEjugDMAyxRkwhgBjQQ5/+is9opfzQNUZa0EIlkRzTg
         MO8OxN3WsLcu868A/Q08LOJpoPVGlU7XteHG4sj42gVHObk61adRavJc5T6gO4Y+oQfi
         ppKg==
X-Gm-Message-State: APuU4Z/4pmD9V8ZAkaSP8qJEQwroq3Anu0ZMabtgJz9foyuRxESpxrod
	8yNo3dW6N6QaI3rFsnCFHEwXq0Ry7m0vGW6IJGd6SUokG0PYpE7XVz6g9PQBq5bH2Qw=
X-Gm-Gg: AZFdTZfpN9cPQMzErWGofiL/zAMtaDS43EcdF/W5vi7HT3NG2AewIcF52VzywMhYtPP
	99GvPzS7rcejadscqv/wIQ2h2P6aiTzdX2vocszaMsmsNnJhHDYBTLuSp/0pM1Uwc1sZsvm6TSP
	zS3uEe4PQkL4p4+6AqzP1Q/M9/IsEXOF/m0uL4v1PkM+SpHaDRQPlMdAYRAHS4iFcfxmPvx2sYr
	QppiGYBd59Xo/lMcnt2x67xDE6N04qm/0Bk23t0zl9gGVgOUAd9GP2JnYysGqV1SVXW6YFBIRp4
	6aVAMrxyeic5ekyprx7+DlG2jkgswx3k9CBw4opiGsOy5znOXsCu8mYdK81O/jfdeCNM9KSRHzz
	nJddECz4fBghpY717bPshz7P8B01svcXRoZgVjkjlNs2B5zDnnKEEGkurQ/6+HRGLK6DvrtKM0L
	jtTVE9+HQIaIJwYMUpT90zHMmvsh2ZhReJUsnR+QKJaO2JNGsVNN+6RQ8z/GoHoaCJWynUQT0zj
	u/KMOS616gl8P4Otb6pnfGwasnVqGD8L8cu7f+wuwmaDmAKKufvtyCpWn0APgtlZXePwvcDytCn
	SXxKepZOtUIrsGDOdIBwtzE5+PLfghj1o/dHR6lzyc9kxdfF29rOHWXoBgGDcFQ+XT00s4Cp3zy
	CGhZOtmOzsU11yQar+XQuPtF0crMd2ArPk8nuww==
X-Received: by 2002:a05:690c:a409:20b0:8b1:8dae:e8a with SMTP id 00721157ae682-8b52043cd97mr88285357b3.20.1796141113025;
        Tue, 01 Dec 2026 08:05:13 -0800 (PST)
Received: from gmail.com ([2a02:4780:2b:1671:0:211d:dc44:1])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033c2d4sm143519587b3.36.2026.12.01.08.05.12
        for <linux-man@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:05:12 -0800 (PST)
Date: Tue, 01 Dec 2026 21:05:10 +0500
From: "Paul Shatyor" <paulshatyor@gmail.com>
To: <linux-man@vger.kernel.org>
Subject: Quick note: Brand mentions for your business
Message-ID: <b08be9af44d99c9ad0711177@gmail.com>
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

Good day,

How are things on your side? I am Paul Shatyor. We help site owners expand their reach by getting mentioned on relevant blogs.

Is link building part of your plan this month?

Besides that, I have a long list of sites by niche. Send me your niche and I will shortlist some.

Thank you,
Paul Shatyor
