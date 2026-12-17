Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512707;
	b=Eu/oDUGso5EdQf0k0dPB0/YoHi943pUxBwudEML/fWiAgoDXNYKElRjfe1eeXs+4kIB+
	 BJvhk5afKuz9CaYMECjIK7e+0OO/dV2KnBiZEhBN4F6J58B21GmjTvDsXeWK1bqfvAiVu
	 IGmJsZOWkps5KzsWhpgJkecJJkOMFzi6fPTxkb2MEel1GJgGwVEP+8hJo4dLWhrG23JsD
	 ZmtLuG+n3XMPH17SmVxLmAkLe5ZBHaDlOx3Ew2NWhtGXrq44m0QLNPSLShtahp2fGw0Qv
	 T2J0O64mJbpNc4fEtSd7btc2Btvk9Q0bZMXWXzu79c45OZ9PFh5cgr3srMTJebi+t0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512707;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pSG1FGGstsgMQV4LXDUm4r/WY9HYHB3NqoUj+IfrE9g=;
	b=0zOGg70T+cu5ChNLj72KqAKBs5yMqORQYyXtqtBvHOlFejwLen6k5SHtrJ7XccGVmJ+6
	 pynp5d0NjedwQfedEmGMn4VKSr80mhL6GkkSUQowaED85y/UU6bbzffV5dbJxpl4xERGF
	 5Xz6IbFzuiC1UdR7dUSuueydhrIJyttTcJYoixtQQCrhgd5dTGotgO2tdhei34eK4Pqlu
	 lHUUZmFUhQYrNH/PTXUmCQP+aGrY9PqtHoE+QbvKKE+fyXNbgH/PLqYtRh6S6QfJeullC
	 9UwyFdbe2p+CsYD/S1bQwBt/EB4wRcOM3ZdCJFFGtCJrtzyFo3EhRO8jZKIOUzuGq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SuvAmoAa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YJR9OC+j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1CB606A329
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SuvAmoAa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YJR9OC+j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pSG1FGGstsgMQV4LXDUm4r/WY9HYHB3NqoUj+IfrE9g=;
	b=SuvAmoAa1uDZiQxi0EVUa/d8b1yRTovoPGuKtKbcJDeQDuYHgcHm/c27f/ALeMnrXqhhWm
	d61c3RT+nGunAXtqPsU/MQDgcTD6I3+BjRYQHtS2fr38fFbkEfmcNtCVniPXkckmcsqkxv
	9ttDmEPqW7Gme5z2Z0q2Yeal4yVOlTI=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-124-Kkb7mLCnMw69eaJU7wFBEQ-1; Thu, 17 Dec 2026 13:05:04 +0000
X-MC-Unique: Kkb7mLCnMw69eaJU7wFBEQ-1
X-Mimecast-MFC-AGG-ID: Kkb7mLCnMw69eaJU7wFBEQ_1797512704
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55effa881b1so11622971cf.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 05:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512703; x=1798117503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pSG1FGGstsgMQV4LXDUm4r/WY9HYHB3NqoUj+IfrE9g=;
        b=YJR9OC+jiM/MYlaxwNuZQqVjl5dlPA1km9KO3g63G1Jffh1t1GyzCYGKKc9Ly3dMob
         +GVlsoMn2fZvxnnsk4bu4BBRTjkdGWQeuC+POTBiq0eoIS4bL/qjIyMoT4wqlbzwe7h2
         2Z6XXdHHHn1ayqWkwPI9sBzjuz3Hk1WtqZzGD+nHXLdSV59suTjTwnMJPTXnQiUbngUf
         ShGD0dyonTg6uqdExQ3S0mFuwKJXvkeVsrprUl9JR3svpi/iwBe429P5tsk+IPhTxE10
         inIVx4hCAsxN8FxmxfgWjHAMHV5XnQhFhnVfaW/DgL/uWt7JQbnhoCrPLaxMDp3Bwpg0
         2t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512703; x=1798117503;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pSG1FGGstsgMQV4LXDUm4r/WY9HYHB3NqoUj+IfrE9g=;
        b=ARJqhI+zjs7bHvUWHgpxnUy+zZI/88D7vyjk/7NnM2c+8GbUBFqy93mH0N/WXhtF2X
         2r1QrZwoY+2Wq6REGWOQyMNBn6fZkQgkaZyFdY63JzWC3BBcqldrvnSCUw9iANn3M8KO
         iMhhCR8Qaa5/X9kukaDQ5bTMAK7zmIN+s2opbz1H528dFsgjed7K3gaA8pizFA/aTwI5
         hM+eqST8HLddS/dQXjtLVgcAmyIL5D0BynXBSN5Ky1LAlpkDvUf8ZEhkggW/03LhyzCQ
         BbxYtxqrhBsnwXx3ObKgQjedxSj3rPmyN0AM9baOZksPxHzW9mVhQ9XqHzXi8804EEzt
         xOTA==
X-Forwarded-Encrypted: i=1; AL+hErHQjwOdIhftbvXRQwQmAIGWfYR9z8uUM+zjZchCx36MyAOzVUnR9OQi8t2ZOJmb+jBrnSCaWfXtGik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjCHCJ/q2wPq2oYOG+u9A4lm0v9ARUZetLzIshyOqZAZm2prJj
	dPx++cUD0KLnEzvPe95b/MQ9c1SK5p1IcexkNngKaaByNec/iLAu8oXnoGSuUE+UdN/DngRSdUt
	1+ErLSwv4vN9oW07yW/dOhngiw4b464caoqRUzcOHXZKZPsy1AMhs/IsEY+FarDQfoNFqlA==
X-Gm-Gg: AZFdTZd5j7Wpie/AwNNn3S6swZtjrzseHCEfdDQ4XFDa/sRgshk7+fgnqAzc+CUttgr
	XGbyENlEgPmp86a4xyKlfO4gAaIassCQ9YrNOrNNpqp8r5sdWLcyGETEfIPTXfIJCfPySetBuxD
	Yp0RFQxHG8y6S43+BJKohGstfCI8OtOk2tkUkKOhAsERU+xUnF8u6PtyTttGqdheGILLOyc5FtZ
	i61wttFxfvsHuCgOoQOa+6+yOnWnujI3Fbj5eqzn8412jJAG8DnEi/8litfIq5voQbipuB0Ehl7
	5bM7IaXhs/CmnFxc0hhVkremev3MXR5Doek2Gqb0cYvB+3+f5dSTOJAmp1acEjmJYtUuom3wwqc
	SiNI9NcqhvcL6c5puRfzQUTSLWG1FzmkUSEYAfFoJtFNtpLEtRxF2/rfxFDRxq2gE4a+eCDuOOF
	CpK5sRgAK4kisyf9VdJBahVnQfv4tDTmgjfAtYoTrCd41PyZi+yTowWCcCKk4=
X-Received: by 2002:ac8:5a06:0:b0:537:dea7:adb1 with SMTP id d75a77b69052e-560508ec767mr24860891cf.4.1797512703379;
        Thu, 17 Dec 2026 05:05:03 -0800 (PST)
X-Received: by 2002:ac8:5a06:0:b0:537:dea7:adb1 with SMTP id d75a77b69052e-560508ec767mr24860431cf.4.1797512702938;
        Thu, 17 Dec 2026 05:05:02 -0800 (PST)
Received: from [192.168.0.116] ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e34sm44123251cf.21.2026.12.17.05.05.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:05:01 -0800 (PST)
Message-ID: <31130004-9083-4957-8889-adf0de1a0309@redhat.com>
Date: Thu, 17 Dec 2026 08:05:00 -0500
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Two copyright notices missing in 6.20?
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: Alejandro Colomar <alx@kernel.org>, Xavier Leroy <Xavier.Leroy@inria.fr>,
 linux-man <linux-man@vger.kernel.org>, Michal Schorm <mschorm@redhat.com>
References: <9d4eec62-bfab-4cf9-ac48-c77dd57b60ac@redhat.com>
 <aukT75oZFuvhwiEd@devuan> <0b9233b7-3c3f-4209-9d01-a1c94aaa8439@redhat.com>
 <aun6mEuYKQG-1IKv@devuan> <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>
 <aw7da6d3idmbHvgf@devuan> <ayMz7zaQibkTOTnz@devuan>
Content-Language: en-US
From: Carlos O'Donell <carlos@redhat.com>
Autocrypt: addr=carlos@redhat.com; keydata=
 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
 hsfHTTi7JQ==
Organization: Red Hat, LLC.
In-Reply-To: <ayMz7zaQibkTOTnz@devuan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 8:01 PM, Alejandro Colomar wrote:
> Hi Carlos,
> 
>> Date: 2026-12-01 15:47:37+0100
>> From: Alejandro Colomar <alx+linux-man@kernel.org>
>>
> 
>>>>> (2) Removal of Linux Foundation copyright statements
>>>>>
>>>>> There were ~116 of Linux Foundation copyright notices present that were removed.
>>>>
>>>> I'm waiting for them to approve it formally.  I expect they will.
>>>
>>> Thank you.
>>>
>>> If you need any help there please just ask and I'll see what I can do.
>>
> 
> This has been approved by the Linux Foundation.
> Message-ID: <CAP31P8sQH+j8gHULez=7uTb=gi3OVc0ZB0p55H=j62zE=zQr_w@mail.gmail.com>

Awesome! Thank you.
  
>>> Until that approval arrives would you consider reinstating the copyright notices
>>> that belong to the Linux Foundation?
> 
> Solved already.
> 
> Please let me know if there are any remaining issues.  I believe all of
> them have been resolved.  I'm preparing for a release soon.

I likely won't be able to review this until the new year, but my initial list was
pretty much all of them and I think we've worked through them.

Thank you very much for your attention to detail and help with the changes.

-- 
Cheers,
Carlos.
