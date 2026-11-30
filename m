Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076924;
	b=vH0ZzOJ5XXjjm20KdgS0OmdI5qEqXLb8rjzqwzmsA3S507ZiYP1e1hF0k09xBrf4/DQN
	 DS8Suqpr/oeoEVGklgqiwco8ZGJa7SYTEb4zDx6yCQkHkYQ1QIMOO0mvMki781ysY5bYX
	 eOyDHRFwMcq01yEE4gYlrA5n+5Cpf2E2VpdPrh1rbmIvJj3O5/1Z7C5V/LGfoLvNqBqoE
	 Zv7NocRhIE/sI7g0qBKBFc6fcIXfFv/eov+F8y5h+EL5kIp06a9IJSi8G7l8mXZL3i8P/
	 Ao0Detd6Cy1voFDXS/KioNp3VRLTGcgb/P28tmWbbMpAi+kmvWQHBAGQfuPZKkN80lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=8nVDRcBbnklqWOZukEV5gspS+VvBd7IIvkk0VGS96uQ=;
	b=YfI9NhCT9m7FbccCCJYck/2+AGQh9X9HeEV08nFOPyVHNsJqVgmCmcfDwjWr8NfR4hL3
	 wiCIVsKAnFn8/SItLAiKEBWM6T1jIIXkspDK9rWiVVrDADiiJ3MjJyPxpA9oPIwKVsEah
	 M8/Sy8TDT0+Yrf1DJpiDrDE5vWEMq4C3D89SqG3XLUePRxe/PvtKMuwBDQulHiRseKuub
	 AloplCwaGe0m9mQ+Iy/wEUgQKXH8ZAmrul1sz335XCpUg/rbv1wc+V5/vqUwjEsWLklhs
	 eaJVqAYbJdVil2jPgytVRkxc000dMPmUmt8soPF7bltB6L6MlGX9VYB3l7W47IeUu1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6Pp1DdE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5948606A33A
	for <linux-man@vger.kernel.org>; Mon, 30 Nov 2026 22:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5948606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6Pp1DdE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so59932845ad.2
        for <linux-man@vger.kernel.org>; Mon, 30 Nov 2026 14:15:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796076923; cv=none;
        d=google.com; s=arc-20260327;
        b=W19ZFG0XuVyc3W4ny3kTVOklQeu5ZGkbPhZtqbNoJtxOlVEu/yxJSbxCudrt45jNKX
         xUlXemDXGHVAfulJCkUAMSQrzAkqQpw1dIBVY3t14eA3d7Xmwx7CLJ6+xEGBAvVjB7vx
         /BPXVAudRaojoujl+sfYbUZapkuXazMruTnyVt+FUq9Qgaiqef0IpT0qI1R8huqmAkKx
         9umTIpM+d54IGHWKc0vrlXoQf7C6ZamETbfBVsgSmuZaqq7pxR0S2Bfug/98clYVBumC
         mKf7cvz7awM9oi02to6PgwMNqI2lWOig0sdl+1VlZt6P3EnJp4/UYOZpk0aq0if+qXxm
         WkAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8nVDRcBbnklqWOZukEV5gspS+VvBd7IIvkk0VGS96uQ=;
        fh=OclAtLKJTQTIvPXBcbgjquIcuF1L0TED2I15vb2Dds8=;
        b=l3HhTxvXoh6voRT+gWL0TIxat+MNFYlZ/u6eqU2ICQICc7gO92WGNlT+s+Vt08eMGL
         wEA2tkdzCLJi8Au7YYkqc/Amwos3An0V0LIiPC2Jx5Xay28KO+nnhp+Z7nLNNSFALHDw
         yDnfUAGrJyr15F1czovJy4XcJqtxx8hdxeHxL5q+YRtRGazubc4xC3ZNMCfd9toVdw8f
         iigNT920HVVIAycNrAY6nnRCiA0wX3ez7/FI1G09Z02us5keGrOpbJW8w/zpCjEdF7R2
         sz06NAj2+gC2tlHpv5cFndIMFy1DmZ6q2N45+j2UEgsWX33DcwKvsUoyFlA7N6nVqHcz
         vXZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076923; x=1796681723; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8nVDRcBbnklqWOZukEV5gspS+VvBd7IIvkk0VGS96uQ=;
        b=k6Pp1DdEZz3JHHEhhsUN4RlihwbnFR8q5GM/dmmDiI4d4g2QE6rtgBU5KjdVsYPRoF
         9Hmpblp/qi+8mI4N8gdbu5rTw7pEkyx/JFm2FYB8aVt2JFjmfyymEFeTT8ppob8kKYos
         xMIz/QpvfWNn1FA6znFnlhnOxuJusgJe3+umwkn9n/hvBksxEXVeju0Olw4L0fiTO2P1
         2p2hgoZM7ljsBoLKzo1xkC9HJIf02NFaBYoebRx81R6XLNPsr34zBgYmTiHrApnEZGjJ
         Mjij9PbJrpH5BEPUNl9QTd7xhZjjAqyKYqudUW1XQWcbtLaex0JzExvYEjq72WOR3B46
         xaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076923; x=1796681723;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nVDRcBbnklqWOZukEV5gspS+VvBd7IIvkk0VGS96uQ=;
        b=aRDr01GSXLMPr7+97IAkKYk+H9PXSxqWQEubCMEPLff9MuG5rXCB0dBwyA9BCXq0pB
         2HoK7gzc+DgZnsRYPj9IAvFz20reIxL9WyC/5jEHUIvU8gdR9wKPERtn7HeAZPNFNSKy
         J5mfKrbB/qcV+uvS+VYXT/loz6RDc2aXaCyDjDCPxyEVWbCz5Z3xUBImEp9Uw7g1lGhV
         WVyrIly8O8hkGlc6sozN8siJYbXJacF0xAMzAbQNrP1e3rGvwSz7HBJryTNsKrkDoJHA
         x4pHePbqyGDl/fIoLgbsgWWjP20IhsbF2GeL8dwvPt2rn/njz/IQhK7n2+we8blpfxRk
         J+OQ==
X-Gm-Message-State: APuU4Z/UI0wrUaeHR/UWqjp1MZUKKP2BlAlswhHPZqa994xHwW/aXkBV
	UQ5md+lNliHO8mTZmu4YmQW1aY7EUfIU4INzJ6tr1DK+c2y8BJQczKI9WcZVR5Od+AcJ9jlkVRL
	6g/7Z5HTTVLvoAz9/Ri8Leok4DhruPzkez1pJ
X-Gm-Gg: AZFdTZcc3CGleXM03MsCFsAT4uW3cpHbEr0v4fDoT63IyH3zDDzf4xPHt5fNq77fZ6d
	uFxTg726YqSqjPQqMxPGO0IB+NLIE++KsY3PcvVVF7pqVoQjTzKmD9ZUQaL0rpC9RipL450Fu/I
	JaA22fkKuK0NaTZQnwpaSUzKuuqola3FYTzJK2IviZ8IBH1K2lx7v8Uh35Mn37QuApJzUJko+fD
	NtZC0t3yMH1F3+tXTtA3ILEUgJ1bxvvA+rV9zWXqEZuZM7m8mFogVgfLOvsCzo7E90Vw/RpOLyt
	0ymrPh9X082aFXpowEe+Sf7V58hazRvEUdUVgtdUi53tf0qykb2D3mpcNU9fVXjsYri1YsR1v8y
	2sFfxTxFS8QMelJNCqY+aKiQqfC46idw7MaBP
X-Received: by 2002:a17:902:e88d:b0:2e9:787c:8e68 with SMTP id
 d9443c01a7336-2f03edef73dmr358139515ad.0.1796076922321; Mon, 30 Nov 2026
 14:15:22 -0800 (PST)
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Josh Marshall <joshua.r.marshall.1991@gmail.com>
Date: Mon, 30 Nov 2026 17:15:11 -0500
X-Gm-Features: Aa3M54pjTGXPhzIp78wt0lw2BNqqc1ktAjtd-T4oOR4RgJ-8BD3AQqFZjuNaXik
Message-ID: <CAFkJGRcLQUXbU3hn8nvmpqfp5RpXUSHUNkS1O_DDEak5PmQwTA@mail.gmail.com>
Subject: How do I add missing information to the BPF.2 manpage?
To: linux-man@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello all,

There are some important features involved with the eBPF syscall
interface which is included in the source headers, but is omitted by
the current manpage.

https://github.com/libbpf/libbpf/blob/master/include/uapi/linux/bpf.h#L174
https://man7.org/linux/man-pages/man2/bpf.2.html

For example, the BPF_BTF_LOAD subcommand.

How can I go about updating things?
