Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475118;
	b=W5lk8qpWyhnqmPGKvrocdUgPsh4TBok/sBS4ZpZO+KLpRPKnVAQMr21H22LTEkS7SGy8
	 2JNpllhkkZlWmM7uy+ljmZgyakVmNUvzWhr3a4NluQ7MB5g57Gqn7/NaD5mFyIMnxMgGC
	 k7Dl/1RfKcG8PDJ4ArNOjTgHnt3aP4AELPSp2iDkdIc5GN2A7zh5PeLjFxvzkKcxdr+xR
	 d338NIZYOWZ82tCdyCqEkCWuzpeDg5O0RdKvY0dSst95k9TIc9U5wfHI2EKq4BdrfxNt4
	 t2UyQcisp6s/LTJqppRGFv5UphcST/zHqVpgOcuqRY/bcXm2vfOr5Vrgu0iTP7MBWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475118;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dk7GP/6xiHQZOoEvc4UO3jFZAf7h2BsHoHucq1EUpyM=;
	b=vuVP40JEQMarvXE6/PU8BuOkYVrXhe5kz6qjH9t7AMVRCs9ePKvlbzzRFVjMMBR6a4N8
	 m1ggPSnW5uyJb0VQszcX8Oo9ybSXQ8ZU2h9uVWXw0U+N6n8W81SMmzrhwzg/Z6N3UFnP/
	 zPD7lE3ohF2ISUTgLQ1/+wDFLO5avO2yGR/TcOPD8tYl8dIvtEmNWRTOHv6UE+FQHFdet
	 HhUUoNlBA7Yx19manFkG67t3Bcl261/DMzQxGhqrrXJ4+BzkOMg/K1jIRqsKbuotwSmQt
	 bACqKkTAzPVazUVKu3s2sa1DG4ej1GlSgF3kNo4Eaok7wsvZ6r1AffCn9+sQnXAycrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyj7P0k8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFB0606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyj7P0k8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7971F00936;
	Thu, 17 Dec 2026 02:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475118;
	bh=dk7GP/6xiHQZOoEvc4UO3jFZAf7h2BsHoHucq1EUpyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fyj7P0k8b5TiHCQas571qicYRMpJMM9mrdRd6fGBiJNfpNf1sAgXXi02M25RUbFrM
	 FCLMiwNI+Jxr+hJmF7n3umcwIDemqKhf+wwNjBSYdLjpa8vweQfDdoyImEbrespM7D
	 m2e4GxeR194R3ghf+PqmQqA/J05NZ4NXUqAzzZ2g4iWsID6QKMo+Rx3W7OVFfZld3v
	 QUdOQXCtaUotLvyV58/DyBN2l8DN3BJHiKgDf6KgDniVhAr5wEyBEngg2sWBUEydlY
	 bP6ZoEs/RdfNBHs5xV9eE158OawVFoXvYz9qVb+BS33M1gXu+nLv4r7qcCI+Ni+eCU
	 hTOJtA140Argg==
Date: Thu, 17 Dec 2026 03:38:35 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNLCRP7bs6j_5_7@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="mg6hqfiqfkmjixg3"
Content-Disposition: inline
In-Reply-To: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>


--mg6hqfiqfkmjixg3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNLCRP7bs6j_5_7@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:24+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Is it possible to split the Code into separte parts? Would help=
 (translation) maintenance.

If you clarify how you would separate it, yeah, we can do it.


Cheers,
Alex

>=20
> "/* This code is in the public domain */\n"
> "\\&\n"
> "#include E<lt>err.hE<gt>\n"
> "#include E<lt>limits.hE<gt>\n"
> "#include E<lt>stddef.hE<gt>\n"
> "#include E<lt>stdint.hE<gt>\n"
> "#include E<lt>stdio.hE<gt>\n"
> "#include E<lt>stdlib.hE<gt>\n"
> "#include E<lt>string.hE<gt>\n"
> "#include E<lt>sys/param.hE<gt>\n"
> "\\&\n"
> "#include E<lt>printf.hE<gt>\n"
> "\\&\n"
> "#define GROUP_SEP  \\[aq]\\[rs]\\[aq]\\[aq]\n"
> "\\&\n"
> "struct Printf_Pad {\n"
> "    char    ch;\n"
> "    size_t  len;\n"
> "};\n"
> "\\&\n"
> "static int b_printf(FILE *stream, const struct printf_info *info,\n"
> "                    const void *const args[]);\n"
> "static int b_arginf_sz(const struct printf_info *info,\n"
> "                    size_t n, int argtypes[n], int size[n]);\n"
> "\\&\n"
> "static uintmax_t b_value(const struct printf_info *info,\n"
> "                    const void *arg);\n"
> "static size_t b_bin_repr(char bin[UINTMAX_WIDTH],\n"
> "                    const struct printf_info *info, const void *arg);\n"
> "static size_t b_bin_len(const struct printf_info *info,\n"
> "                    ptrdiff_t min_len);\n"
> "static size_t b_pad_len(const struct printf_info *info,\n"
> "                    ptrdiff_t bin_len);\n"
> "static ssize_t b_print_prefix(FILE *stream,\n"
> "                    const struct printf_info *info);\n"
> "static ssize_t b_pad_zeros(FILE *stream, const struct printf_info *info,=
\n"
> "                    ptrdiff_t min_len);\n"
> "static ssize_t b_print_number(FILE *stream,\n"
> "                    const struct printf_info *info,\n"
> "                    const char bin[UINTMAX_WIDTH],\n"
> "                    size_t min_len, size_t bin_len);\n"
> "static char pad_ch(const struct printf_info *info);\n"
> "static ssize_t pad_spaces(FILE *stream, size_t pad_len);\n"
> "\\&\n"
> "int\n"
> "main(void)\n"
> "{\n"
> "    if (register_printf_specifier(\\[aq]b\\[aq], b_printf, b_arginf_sz) =
=3D=3D -1)\n"
> "        err(EXIT_FAILURE, \"register_printf_specifier(\\[aq]b\\[aq], ...=
)\");\n"
> "    if (register_printf_specifier(\\[aq]B\\[aq], b_printf, b_arginf_sz) =
=3D=3D -1)\n"
> "        err(EXIT_FAILURE, \"register_printf_specifier(\\[aq]B\\[aq], ...=
)\");\n"
> "\\&\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%llb;\\[rs]n\", 0x5Ellu);\n"
> "    printf(\"%lB;\\[rs]n\", 0x5Elu);\n"
> "    printf(\"%b;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%hB;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%hhb;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%jb;\\[rs]n\", (uintmax_t)0x5E);\n"
> "    printf(\"%zb;\\[rs]n\", (size_t)0x5E);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#b;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%#B;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%10b;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%010b;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"%.10b;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%-10B;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%\\[aq]B;\\[rs]n\", 0x5Eu);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#16.12b;\\[rs]n\", 0xAB);\n"
> "    printf(\"%-#\\[aq]20.12b;\\[rs]n\", 0xAB);\n"
> "    printf(\"%#\\[aq]020B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#020B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%\\[aq]020B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%020B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#021B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%\\[aq]021B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%021B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#022B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%\\[aq]022B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%022B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%#023B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%\\[aq]023B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%023B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%-#\\[aq]19.11b;\\[rs]n\", 0xAB);\n"
> "    printf(\"%#\\[aq]019B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%#019B;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "    printf(\"%\\[aq]019B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%019B;\\[rs]n\", 0xAB);\n"
> "    printf(\"%#016b;\\[rs]n\", 0xAB);\n"
> "    printf(\"....----....----....----....----\\[rs]n\");\n"
> "\\&\n"
> "    return 0;\n"
> "}\n"
> "\\&\n"
> "static int\n"
> "b_printf(FILE *stream, const struct printf_info *info,\n"
> "         const void *const args[])\n"
> "{\n"
> "    char               bin[UINTMAX_WIDTH];\n"
> "    size_t             min_len, bin_len;\n"
> "    ssize_t            len, tmp;\n"
> "    struct Printf_Pad  pad =3D {0};\n"
> "\\&\n"
> "    len =3D 0;\n"
> "\\&\n"
> "    min_len =3D b_bin_repr(bin, info, args[0]);\n"
> "    bin_len =3D b_bin_len(info, min_len);\n"
> "\\&\n"
> "    pad.ch =3D pad_ch(info);\n"
> "    if (pad.ch =3D=3D \\[aq] \\[aq])\n"
> "        pad.len =3D b_pad_len(info, bin_len);\n"
> "\\&\n"
> "    /* Padding with \\[aq] \\[aq] (right aligned) */\n"
> "    if ((pad.ch =3D=3D \\[aq] \\[aq]) && !info-E<gt>left) {\n"
> "        tmp =3D pad_spaces(stream, pad.len);\n"
> "        if (tmp =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len +=3D tmp;\n"
> "    }\n"
> "\\&\n"
> "    /* \"0b\"/\"0B\" prefix */\n"
> "    if (info-E<gt>alt) {\n"
> "        tmp =3D b_print_prefix(stream, info);\n"
> "        if (tmp =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len +=3D tmp;\n"
> "    }\n"
> "\\&\n"
> "    /* Padding with \\[aq]0\\[aq] */\n"
> "    if (pad.ch =3D=3D \\[aq]0\\[aq]) {\n"
> "        tmp =3D b_pad_zeros(stream, info, min_len);\n"
> "        if (tmp =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len +=3D tmp;\n"
> "    }\n"
> "\\&\n"
> "    /* Print number (including leading 0s to fill precision) */\n"
> "    tmp =3D b_print_number(stream, info, bin, min_len, bin_len);\n"
> "    if (tmp =3D=3D EOF)\n"
> "        return EOF;\n"
> "    len +=3D tmp;\n"
> "\\&\n"
> "    /* Padding with \\[aq] \\[aq] (left aligned) */\n"
> "    if (info-E<gt>left) {\n"
> "        tmp =3D pad_spaces(stream, pad.len);\n"
> "        if (tmp =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len +=3D tmp;\n"
> "    }\n"
> "\\&\n"
> "    return len;\n"
> "}\n"
> "\\&\n"
> "static int\n"
> "b_arginf_sz(const struct printf_info *info, size_t n, int argtypes[n],\n"
> "            [[maybe_unused]] int size[n])\n"
> "{\n"
> "    if (n E<lt> 1)\n"
> "        return -1;\n"
> "\\&\n"
> "    if (info-E<gt>is_long_double)\n"
> "        argtypes[0] =3D PA_INT | PA_FLAG_LONG_LONG;\n"
> "    else if (info-E<gt>is_long)\n"
> "        argtypes[0] =3D PA_INT | PA_FLAG_LONG;\n"
> "    else\n"
> "        argtypes[0] =3D PA_INT;\n"
> "\\&\n"
> "    return 1;\n"
> "}\n"
> "\\&\n"
> "static uintmax_t\n"
> "b_value(const struct printf_info *info, const void *arg)\n"
> "{\n"
> "    if (info-E<gt>is_long_double)\n"
> "        return *(const unsigned long long *)arg;\n"
> "    if (info-E<gt>is_long)\n"
> "        return *(const unsigned long *)arg;\n"
> "\\&\n"
> "    /* short and char are both promoted to int */\n"
> "    return *(const unsigned int *)arg;\n"
> "}\n"
> "\\&\n"
> "static size_t\n"
> "b_bin_repr(char bin[UINTMAX_WIDTH],\n"
> "           const struct printf_info *info, const void *arg)\n"
> "{\n"
> "    size_t     min_len;\n"
> "    uintmax_t  val;\n"
> "\\&\n"
> "    val =3D b_value(info, arg);\n"
> "\\&\n"
> "    bin[0] =3D \\[aq]0\\[aq];\n"
> "    for (min_len =3D 0; val; min_len++) {\n"
> "        bin[min_len] =3D \\[aq]0\\[aq] + (val % 2);\n"
> "        val E<gt>E<gt>=3D 1;\n"
> "    }\n"
> "\\&\n"
> "    return MAX(min_len, 1);\n"
> "}\n"
> "\\&\n"
> "static size_t\n"
> "b_bin_len(const struct printf_info *info, ptrdiff_t min_len)\n"
> "{\n"
> "    return MAX(info-E<gt>prec, min_len);\n"
> "}\n"
> "\\&\n"
> "static size_t\n"
> "b_pad_len(const struct printf_info *info, ptrdiff_t bin_len)\n"
> "{\n"
> "    ptrdiff_t  pad_len;\n"
> "\\&\n"
> "    pad_len =3D info-E<gt>width - bin_len;\n"
> "    if (info-E<gt>alt)\n"
> "        pad_len -=3D 2;\n"
> "    if (info-E<gt>group)\n"
> "        pad_len -=3D (bin_len - 1) / 4;\n"
> "\\&\n"
> "    return MAX(pad_len, 0);\n"
> "}\n"
> "\\&\n"
> "static ssize_t\n"
> "b_print_prefix(FILE *stream, const struct printf_info *info)\n"
> "{\n"
> "    ssize_t len;\n"
> "\\&\n"
> "    len =3D 0;\n"
> "    if (fputc(\\[aq]0\\[aq], stream) =3D=3D EOF)\n"
> "        return EOF;\n"
> "    len++;\n"
> "    if (fputc(info-E<gt>spec, stream) =3D=3D EOF)\n"
> "        return EOF;\n"
> "    len++;\n"
> "\\&\n"
> "    return len;\n"
> "}\n"
> "\\&\n"
> "static ssize_t\n"
> "b_pad_zeros(FILE *stream, const struct printf_info *info,\n"
> "            ptrdiff_t min_len)\n"
> "{\n"
> "    ssize_t    len;\n"
> "    ptrdiff_t  tmp;\n"
> "\\&\n"
> "    len =3D 0;\n"
> "    tmp =3D info-E<gt>width - (info-E<gt>alt * 2);\n"
> "    if (info-E<gt>group)\n"
> "        tmp -=3D tmp / 5 - !(tmp % 5);\n"
> "    for (ptrdiff_t i =3D tmp - 1; i E<gt> min_len - 1; i--) {\n"
> "        if (fputc(\\[aq]0\\[aq], stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "\\&\n"
> "        if (!info-E<gt>group || (i % 4))\n"
> "            continue;\n"
> "        if (fputc(GROUP_SEP, stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "    }\n"
> "\\&\n"
> "    return len;\n"
> "}\n"
> "\\&\n"
> "static ssize_t\n"
> "b_print_number(FILE *stream, const struct printf_info *info,\n"
> "               const char bin[UINTMAX_WIDTH],\n"
> "               size_t min_len, size_t bin_len)\n"
> "{\n"
> "    ssize_t  len;\n"
> "\\&\n"
> "    len =3D 0;\n"
> "\\&\n"
> "    /* Print leading zeros to fill precision */\n"
> "    for (size_t i =3D bin_len - 1; i E<gt> min_len - 1; i--) {\n"
> "        if (fputc(\\[aq]0\\[aq], stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "\\&\n"
> "        if (!info-E<gt>group || (i % 4))\n"
> "            continue;\n"
> "        if (fputc(GROUP_SEP, stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "    }\n"
> "\\&\n"
> "    /* Print number */\n"
> "    for (size_t i =3D min_len - 1; i E<lt> min_len; i--) {\n"
> "        if (fputc(bin[i], stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "\\&\n"
> "        if (!info-E<gt>group || (i % 4) || !i)\n"
> "            continue;\n"
> "        if (fputc(GROUP_SEP, stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "    }\n"
> "\\&\n"
> "    return len;\n"
> "}\n"
> "\\&\n"
> "static char\n"
> "pad_ch(const struct printf_info *info)\n"
> "{\n"
> "    if ((info-E<gt>prec !=3D -1) || (info-E<gt>pad =3D=3D \\[aq] \\[aq])=
 || info-E<gt>left)\n"
> "        return \\[aq] \\[aq];\n"
> "    return \\[aq]0\\[aq];\n"
> "}\n"
> "\\&\n"
> "static ssize_t\n"
> "pad_spaces(FILE *stream, size_t pad_len)\n"
> "{\n"
> "    ssize_t  len;\n"
> "\\&\n"
> "    len =3D 0;\n"
> "    for (size_t i =3D pad_len - 1; i E<lt> pad_len; i--) {\n"
> "        if (fputc(\\[aq] \\[aq], stream) =3D=3D EOF)\n"
> "            return EOF;\n"
> "        len++;\n"
> "    }\n"
> "\\&\n"
> "    return len;\n"
> "}\n"
>=20

--=20
<https://www.alejandro-colomar.es>

--mg6hqfiqfkmjixg3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSyoACgkQ64mZXMKQ
wqltFA/+IEnx+JT52VcglHDvxBPO4CMVOouIRum7eHX/7ftVmQWlP+RfbhE0fSM0
tJuuFuCyx+24ye5bFX5whF44/aG/YLP3slo3f/8+p4oDIeQS2iEj2KO+nGcMrVTE
JL8wA72JSNt6z6AqfBFw16HNHnXQ6xmb00SvSuH0rWhVOp+FNiJ99TCActgOGkMx
4HLhtJTzzA6YTDc600EfgA9Q0FdCh53gFDdba1rNVsjsgFoSW1r2Y/uyeB/tE8SM
rwlACN0ZCYZs8VvZzkDvuRSte+Fq6oG6upZ4M8NP4JlusxeOpQB1PtiONGB8VvAE
e3avmIcRLVVcubc1HL2PCiR+gAufyzmsXsOSvqgjXvXM5lVBsYua2y5sXo30kv/q
QYZL+Qp+PacuCGms6P7u7VzlECBKbEb8DEpAczoFidtYcB9fD65UKQi8pFTR8BiF
FT1RGz8t4BFNyWxqmPswgglCbMmgNmBUiOORVgloYbDI8VpBi4efpBbcPnCKP2A7
nhYq4D6jaJi63t4MJjssbrE8gu2exV/jk7Vz5fM1KinzW7JcK2pQ35OKnvvDdlq+
FNvWRXkKRiKUnRL98v2FOHKFSosiFy03IIYquL0oV/DjnYIiCE0u86F2R2Aoff2H
fW23vXl4pfQqGEbsmzWZLQomhFg3qHG/bK6Wn0b31ipNVllnvLs=
=4vpk
-----END PGP SIGNATURE-----

--mg6hqfiqfkmjixg3--
