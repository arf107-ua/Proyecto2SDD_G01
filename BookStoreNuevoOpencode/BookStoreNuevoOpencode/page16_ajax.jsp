<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page16"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page16.do${wrAjax ? '#!ajax=true' : ''}" styleId="page16FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page16">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page16"/>
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page16"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('page16_grid_0', pageContext)}">
			<ControlData control="page16_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_4 alpha agrd_8">
					<div class="wr-ajaxDiv" id="page16_cell_0"></div>
				</div>
				<div class="grid_8 omega agrd_16">
					<div class="wr-ajaxDiv" id="page16_cell_4"></div>
				</div>
					<div class="clear"></div>
</div>
</webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('page16_cell_0,page16_grid_0', pageContext)}">
			<ControlData control="page16_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="hinu3_0"></div>
</webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('hinu3_0,page16_cell_0,page16_grid_0', pageContext)}">
			<ControlData control="hinu3_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty hinu3) and (hinu3.dataSize gt 0)}">
		<% { int levelVisibleLinks = 0; %>
		<div class="plain ">
			<div class="plain HierarchicalIndexUnit">
				<table cellpadding="1" cellspacing="1">
					<c:forEach var="level1current" varStatus="level1status" items="${hinu3.data}">
						<c:set var="level1" value="${level1status.index}" />
						<c:choose>
						   <c:when test="${hinu3.currentIndex eq level1}"><c:set var="currentCSS" value="Current"/></c:when>
						   <c:otherwise><c:set var="currentCSS" value=""/></c:otherwise>   
						</c:choose>						
						<tr class="row${currentCSS}">
								<td>
  										  <a href="<webratio:Link escapeXml="true" link="ln66" position="level1"/>" class=" link"  onclick="">
										<img src="WRResources/spacer.gif" class="bullet" border="0" />
										  </a>
								</td>
									<th nowrap="nowrap" class=" header">
										category
									</th>
								<td class=" value string">
										  <a href="<webratio:Link escapeXml="true" link="ln66" position="level1"/>" class=" link"  onclick="">
										  <c:out value="${level1current.category}"/>
										  </a>
								</td>
						</tr>
					</c:forEach>
				</table>
			</div>
		</div>
		<% } %>
</c:if>
  </webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('page16_cell_4,page16_grid_0', pageContext)}">
			<ControlData control="page16_cell_4" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu11_0"></div>
</webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('pwu11_0,page16_cell_4,page16_grid_0', pageContext)}">
			<ControlData control="pwu11_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr13', null, pageContext)}">
<c:choose>
<c:when test="${not(empty pwu11) and (pwu11.dataSize gt 0)}">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table border="0" cellspacing="1" cellpadding="2">
						<!-- begin header -->
						<tr>
							<th class=" header"></th>
					        <th nowrap="nowrap" class=" header">
						             <a title="title" id="pwu11att10" onclick="return ajaxRequest('<webratio:Link link="pwu11att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu11att10', sourcePage: 'page16'}))" class=" sort" href="<webratio:Link link="pwu11att10" position="index"/>">							
					title</a>
					        </th>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu11.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
						        <td class=" link<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<a href="<webratio:Link escapeXml="true" link="ln64" position="index"/>" class="link<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="return ajaxRequest('<webratio:Link link="ln64" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln64', sourcePage: 'page16'}))" >
						            <img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Details"/>					
										</a>
							    </td>
								   <td class=" link<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">
										<a href="<webratio:Link escapeXml="true" link="ln64" position="index"/>" class=" link<c:if test="${pwu11.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="return ajaxRequest('<webratio:Link link="ln64" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln64', sourcePage: 'page16'}))" >
									<c:out value="${current.title}"/>
										</a>
								   </td>
						</tr>
					</c:forEach>
				</table>
			</div>
		</div>
</c:when>
<c:otherwise>
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table>
				    <tr>
				      <td><bean:message key="nobooks"/></td>
				    </tr>
				</table>
			</div>
		</div>
</c:otherwise>
</c:choose>
</c:if></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>