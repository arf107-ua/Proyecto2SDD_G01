<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/plain; charset=UTF-8"%>  
<webratio:Page page="page3"/>
<%@ page import="org.apache.commons.lang.ObjectUtils"%>
<%@ page import="com.fasterxml.jackson.core.io.JsonStringEncoder"%>
[
	<c:forEach var="current" varStatus="status" items="${inu1.data}">
		<c:set var="index" value="${status.index}"/>
		{
			"value": "<c:set var="currentValue" value="${current.name}"/><%= JsonStringEncoder.getInstance().quoteAsString((String) pageContext.getAttribute("currentValue")) %>",
			"wrId": "<c:set var="currentKey" value="${current.oid}"/><%= JsonStringEncoder.getInstance().quoteAsString(ObjectUtils.toString(pageContext.getAttribute("currentKey"))) %>"
		}<c:if test="${not(status.last)}">,</c:if>
	</c:forEach>
]