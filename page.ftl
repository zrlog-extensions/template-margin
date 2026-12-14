<#include "header.ftl">
<#if tipsName?has_content><h1>${tipsName?html}</h1><#else>
<h1>${_res.recent!'Latest writing'}</h1>
<#if _res.introText?has_content><p class="intro">${_res.introText?html}</p></#if>
</#if>
<#if data?? && data.rows?has_content>
<div class="entries">
<#list data.rows as post>
<article>
<div class="meta"><time>${post.releaseTime?split("T")[0]}</time>
<#if post.typeUrl?has_content><a href="${post.typeUrl?html}">${(post.typeName!'')?html}</a></#if></div>
<h2><a href="${post.url?html}">${post.title?html}</a></h2>
<div class="summary">${post.digest!''}</div>
</article>
</#list>
</div>
<#else><p>${_res.empty!'No articles yet.'}</p></#if>
<#include "pager.ftl">
<#include "footer.ftl">
