Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395369;
	b=qC74vwTW9/qNTfCyHldKp5L7Qe8nN2xM6kuIguj9N6V6xAOEG9lS+/DIUpwpGG2kyxV9
	 PKLa72lstM/06ZT0vbrStxMoga8JLk5KpZEsWUI5Tezhws9KY28dWV7Vi9A3wrUjULboA
	 d4pu1REZEppmp0vqDavy+AyvdJYmWTYgf+6IMbrk/ZxkPHDxnqxiU4mASg8jgY+Tw8b9L
	 Q6TSv4YFTiZqZ1PAhX1Sb/xdl0HMj8+85ZSEcqoB0W8XXQRkhclBm6K5T82k4o36SyQQ1
	 m8iC8WYJM09v1sgNSIsX/5z3cPFdPkJhBslXJq5ZoU/eVPT4f7YY+z8k/rvbn/X6UUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQ2uT6W8YYZ6h6CvAOD817kUuvOgp58ngyi584Jg7ug=;
	b=JWxNyOqcoFLRM1fFqsVxQTAgeoU8S8lFgxp6ajEu+AQpibcTo1ykkp065i2xnjw+GZSu
	 2mktak4CRTjFtsVihzm53pqTf1FLZWBVb+37u37fDZEt/mumYDkM5arJBIiuNoVWFbMTK
	 N5xZF/hnqAKxeKxvbBbDH1o1apDvNWQqIRnqnfapWRXEn/n4mRVHdRqkPD8CRK2+tmPL2
	 40i1w90VmVnMa94GcvZCp2S4bgaZFmUrSSmro8wacl4rtouKlHLCxoCEDawlKWDRTKz8f
	 fkc67LBUL6RDCLPSC+RZ/jqqfHF6NNfxyq9XsT8JZfJRItFWAE4dokEAxVnKCqeuQFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3FccrH7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06ED5606A31A
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 18:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06ED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3FccrH7
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso3225370c88.1
        for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 10:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395368; cv=none;
        d=google.com; s=arc-20260327;
        b=YKnA0gwE5WwQFM6Y8b9p5J5kSCrn2EUEkYgDxegpL/YNmW8mh/j8U4EGuIV/gZfYMk
         IODxoLlmRpoP9/lFz4HnaiRu0QicGY/xWQA8+ljjSsnW9wmbUD04k9W0lEn+Y+U3rZ4G
         ItOhww7ghWKn57xQs0TinLjujhg3lRuCM/7UD9fvbUNosim39lN9TBOOV4BMiL8OgYPz
         jsa30XA1ERE8rq1R60IJ+D8mTJPzNsgOL3lDucC/GeHK7guSJKY9Hn1aXYlEskkCAXjV
         loCDcc4OzgGK+k18GbX7YwnySUdc7lLaZGZTuTEDNgiR7U474EMoEq4dsbSmx7JI0DFM
         E+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQ2uT6W8YYZ6h6CvAOD817kUuvOgp58ngyi584Jg7ug=;
        fh=sQzH1CKZjS3v9z47T/jUnFPDStM8W9kqH3QPsg3yrio=;
        b=iKsgXuhpE3PYqsiMUMRb/7z7xBM2oVcN4mAkoHJ/6ni4h/XsLuQrQL0daGy//bdhIJ
         6qmXMrMgMJzh8yBNUcmey26YZnAd38/s7CHUVzW+II6MVbceftP7ELE8ZTf4DwLk86dT
         S73PKkuy2YBrLKX/8abfjM8AmPPDqEChQlgg9msrU2SCcPcp/SdpuQ8I+A2d5GMwyWNt
         X5iRN6sJAWUaJEH2vFsn6vlNiZhPmjS0AIOZacHldjOSwGAakmrtIqmO39lEUQOboL6H
         2zRJMEslHsxxsWbOy2JuePEATMFHxTCgt7rOLNYN4gaFjuNXB/2Fap+fcEK+RdmwmwzT
         Ox9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395368; x=1799000168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQ2uT6W8YYZ6h6CvAOD817kUuvOgp58ngyi584Jg7ug=;
        b=p3FccrH7ppErRrJCunqNnbUus5sDfMV7T3aJtE42QUS9Aen3FAaNIwVbcaitTsLtFG
         6k6BaiVneA/Xbb782jrYXBvNAHephwFgIZ+3+HUWsPQF70Uw+pXuXUQt6k8ZrFvrYb5x
         +lYPTRjvxB/nEOFTXq+eGCqtjMEGD6nRGHGCiyWp9MOsGF0+c3hZ9O9CAFS7VeW2ZOW4
         z23KMKFXahg/38+jIEWpjHZT0RUmkeL3kwvYN+iHgWh4cl1YJWag3+9J1m4XUX2xIaFE
         5uVxk3Ypj1CmtlBHh3kKoxLYwfm+FQB4E9M+RnMXNlQjmNjHWtQAw418ac1aRlcGj3vw
         4DLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395368; x=1799000168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQ2uT6W8YYZ6h6CvAOD817kUuvOgp58ngyi584Jg7ug=;
        b=jEB+rKSWTm8gegLsTVY61EOkHlfRLbyPQ+ve1JRNsjOUETJGcX/GAxe6OFNi6olOov
         BS8aYySrBjENwItIdk15RVnxnSDHJJj7T3QFmvsONP4p+NFovcFYHDsH6tZqtlhgfzM0
         E4Np3CE6Dz2qQJdiiwDbO6aLbcMBe7xsc6746KL8lbs0bFDGM6qvudvFFgwABMQXnBFL
         y+vXjDa0EkBHTrEbbinhlMJrnxbl3E5TF/sV0piZiZdGZ8fGw0OSE812QqgqS8IEUReJ
         3D47LSn1l333in+GMHiIu54G1PtS56nWfd+wOdevdXhHhPRlxyT5aI3Jz6bRY850teE3
         1sgw==
X-Forwarded-Encrypted: i=1; AL+hErGdoEx4M9R9dF220sT0iiw6iL3/d73KwxAQ9NMwFs6ZfhP8HS9ot7dz1AfBObXke3BYwCUhJC74zY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJFT4YlAjCDkgwlEGswo1r0dJ/epHjPFxYsqdW/iyulIpWIl4S
	oYLg+e/OzcUgA1rsL4zvm0QTtov9ybwu1IR8PN42jDlNPct0asno8ao1uhiThgzawm/zx4ns2LZ
	jbJGmTwkPKh9biOi0GtudaJYElKtxaE8=
X-Gm-Gg: AZFdTZewXedc+kFu/A9/ka6nbkXX5SEVLRQCUft3CBjUiXi74XH90WTmHdIE05jf0jQ
	qt6OAsffaN1Dvfn+GtseT5U2s7HyLz2Dhyj0vcek7BBXZ07W4n3HsRke7OO+FCtydGEGWrBfWJ/
	AZ7K3WRgUJZKxkqFKdquR9/T+kvXz/XRcvJLCWIBoOvrspYjLp6oLG6M39IBEMXERP2bOMKGH7U
	6XflCVmdS/C6cF0Yy8jI5ibPDVYPdVcGNVQVB1yE6Gj6V9M0bHduNC4wo6ePNJLqp9SpIoiifbb
	sYIpDixswKeWRxz6jqhEBXn0BB5gJgBKvRTlifzWFGWcPfIaiCREfjdFR0aesZJSvT9CckU27rp
	B4TSJlQPVJQe7N9qgwblSvtiwQZMIRB+6Wz1jU5b9C7peTtAnSS5iFO//1A==
X-Received: by 2002:a05:7023:a8e:b0:185:b157:f271 with SMTP id
 a92af1059eb24-1c9b78e3c24mr26755020c88.23.1798395368011; Sun, 27 Dec 2026
 10:16:08 -0800 (PST)
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de> <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de> <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid> <ayrmQkxT2uSpQfgp@devuan>
 <20261222213540.y2hkqyfpj5m6tiko@illithid> <ayrvfodA8t2ZipPC@devuan>
In-Reply-To: <ayrvfodA8t2ZipPC@devuan>
From: Dave Kemper <saint.snit@gmail.com>
Date: Sun, 27 Dec 2026 12:15:56 -0600
X-Gm-Features: Aa3M54oNbzNOhfE_IyxejvTALRaMnsRbLg00uFfm0pJCIERH23rR8N6IpVk8-ik
Message-ID: <CACRhBXPK2M+JO9Fug0AshV4kT__1Zx2XA+DUzwLeyOciB3VN6w@mail.gmail.com>
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: "G. Branden Robinson" <g.branden.robinson@gmail.com>, Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org, groff@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 3:51=E2=80=AFPM Alejandro Colomar
<alx+linux-man@kernel.org> wrote:
> I think a reasonable compromise would be to use italics for uses of
> options, including parametric ones (since it's often obvious from the
> context what is parametric, and also they're rarely parametric), and
> carefully and tastefully use exceptions where italics might remain
> ambiguous, possibly using bold/italics or italics/roman.
>
> But in general, I prefer using mention/use as the distinction, with uses
> going fully in italics, as the default.

The important distinction is between running text and things a user
might type, whether those things be a "mention" or a "use."  Under
what circumstances is it important for the reader to distinguish
between a mention and a use?  And how do you even decide which is
which unambiguously?  "To accomplish this, you can use the -a, -b, or
-c flag."  Are those uses, because you're telling the user to use one
of the flags?  Or are they mentions, because you're giving a list of
possibilities but letting the user choose one of them?  If the answer
is "It doesn't matter," then there seems no reason to typographically
differentiate a mention from a use.  The context should always make
this obvious.  Use typographic changes to distinguish typed text from
sentence text, which is NOT always obvious without the markup.
