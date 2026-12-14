<#include "header.ftl">
<#if log??>
<article class="reading">
<div class="meta"><time>${log.releaseTime?split("T")[0]}</time>
<#if log.typeUrl?has_content><a href="${log.typeUrl?html}">${(log.typeName!'')?html}</a></#if></div>
<h1>${log.title?html}</h1>
<#include "article.ftl">
<#include "comment.ftl">
</article>
</#if>
<#include "footer.ftl">
