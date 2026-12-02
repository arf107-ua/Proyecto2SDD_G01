<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="report" uri="http://www.webratio.com/2006/TagLib/Report/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/xml; charset=UTF-8"%> 
<webratio:Page page="page72"/>
<report:Report template="Cart.jasper" type="pdf">
<Report>
<div class="container_12">
				<div class="grid_4 alpha agrd_8">
<MyCart dataSize="${mdu8.dataSize}">
    <i18n.totalAmount>total amount</i18n.totalAmount>
    <i18n.date>date</i18n.date>
    <i18n.status>status</i18n.status>
    <i18n.fullName>full name</i18n.fullName>
  <c:forEach var="current" varStatus="status" items="${mdu8.data}">
    <c:set var="index" value="${status.index}"/>
    <Order>
        <totalAmount><fmt:formatNumber value="${current.totalAmount}" pattern="${sbt1Pattern}"/></totalAmount>
        <date><fmt:formatDate value="${current.date}" pattern="${timestampPattern}"/></date>
        <status><c:if test="${not(empty current.status)}"><c:choose><c:when test="${current.status}"><bean:message key="boolean.yes"/></c:when><c:otherwise><bean:message key="boolean.no"/></c:otherwise></c:choose></c:if></status>
        <fullName><c:out value="${current.fullName}"/></fullName>
    </Order>
  </c:forEach>
</MyCart>
				</div>
				<div class="grid_4 agrd_8">
<CartItems dataSize="${mdu7.dataSize}">
    <i18n.title>title</i18n.title>
    <i18n.language>language</i18n.language>
    <i18n.pages>pages</i18n.pages>
    <i18n.published>published</i18n.published>
    <i18n.price>price</i18n.price>
    <i18n.cover>cover</i18n.cover>
  <c:forEach var="current" varStatus="status" items="${mdu7.data}">
    <c:set var="index" value="${status.index}"/>
    <Book>
        <title><c:out value="${current.title}"/></title>
        <language><c:out value="${current.language}"/></language>
        <pages><c:out value="${current.pages}"/></pages>
        <published><c:out value="${current.published}"/></published>
        <price><fmt:formatNumber value="${current.price}" pattern="${sbt1Pattern}"/></price>
        <cover><c:set var="blob" value="${current.cover}"/><%com.webratio.struts.reports.jasper.ReportTag.writeBLOBFilePath(pageContext, "blob");%></cover>
    </Book>
  </c:forEach>
</CartItems>
				</div>
				<div class="grid_4 omega agrd_8">
<Quantity dataSize="${mdu1.dataSize}">
    <i18n.quantity>quantity</i18n.quantity>
  <c:forEach var="current" varStatus="status" items="${mdu1.data}">
    <c:set var="index" value="${status.index}"/>
    <OrderItem>
        <quantity><fmt:formatNumber value="${current.quantity}" pattern="${integerPattern}"/></quantity>
    </OrderItem>
  </c:forEach>
</Quantity>
				</div>
					<div class="clear"></div>
</div>
</Report>
</report:Report>