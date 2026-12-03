<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page66"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page66_miu8.do${wrAjax ? '#!ajax=true' : ''}" styleId="page66_miu8FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page66_miu8">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page66_miu8"/>
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page66"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('page66_grid_0', pageContext)}">
			<ControlData control="page66_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page66_cell_0"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page66_cell_12"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page66_cell_0,page66_grid_0', pageContext)}">
			<ControlData control="page66_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau2_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau2_0,page66_cell_0,page66_grid_0', pageContext)}">
			<ControlData control="dau2_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty dau2) and (dau2.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Details</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain DataUnit">
			    <table>
							<tr class="row">
			        		  	<th class=" header">name</th>
			        		  	<td class=" value string"><c:out value="${dau2.data.name}"/></td>
			        		</tr>
				  <tr>
				  <td colspan="2">
			           <table>
			               <tr>
			               </tr>
			           </table>
			        </td>
			      </tr>  
			    </table> 
			 </div>
		 </div>
	</div>
</div>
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
		<c:if test="${webratio:isLayoutRefreshed('page66_cell_12,page66_grid_0', pageContext)}">
			<ControlData control="page66_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu14_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu14_0,page66_cell_12,page66_grid_0', pageContext)}">
			<ControlData control="pwu14_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:choose>
<c:when test="${not(empty pwu14) and (pwu14.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Book List</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table border="0" cellspacing="1" cellpadding="2">
						<!-- begin header -->
						<tr>
							<th class=" header"></th>
					        <th nowrap="nowrap" class=" header">
						             <a title="cover (thumbnail)" id="pwu14att12" onclick="return ajaxRequest('<webratio:Link link="pwu14att12" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu14att12', sourcePage: 'page66_miu8'}))" class=" sort" href="<webratio:Link link="pwu14att12" position="index"/>">							
					cover (thumbnail)</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="title" id="pwu14att10" onclick="return ajaxRequest('<webratio:Link link="pwu14att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu14att10', sourcePage: 'page66_miu8'}))" class=" sort" href="<webratio:Link link="pwu14att10" position="index"/>">							
					title</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="language" id="pwu14att37" onclick="return ajaxRequest('<webratio:Link link="pwu14att37" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu14att37', sourcePage: 'page66_miu8'}))" class=" sort" href="<webratio:Link link="pwu14att37" position="index"/>">							
					language</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="pages" id="pwu14att39" onclick="return ajaxRequest('<webratio:Link link="pwu14att39" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu14att39', sourcePage: 'page66_miu8'}))" class=" sort" href="<webratio:Link link="pwu14att39" position="index"/>">							
					pages</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="published" id="pwu14att38" onclick="return ajaxRequest('<webratio:Link link="pwu14att38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu14att38', sourcePage: 'page66_miu8'}))" class=" sort" href="<webratio:Link link="pwu14att38" position="index"/>">							
					published</a>
					        </th>
			<c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
<th class=" header"></th> 
			</c:if>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu14.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Details"/>
								</td>
								   <td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> blob">				
										<c:if test="${not (empty current.coverThumbnail)}">
		<img border="0"  src="<webratio:BLOB value="${current.coverThumbnail}"/>" alt="<c:out value="${current.coverThumbnail.name}"/>" title="<c:out value="${current.coverThumbnail.name}"/>"/> 
  </c:if>
								   </td>
								   <td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.title}"/>
								   </td>
								   <td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.language}"/>
								   </td>
								   <td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.pages}"/>
								   </td>
								   <td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.published}"/>
								   </td>
			<c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
									<td class=" value<c:if test="${pwu14.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu14.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
		 			<a title="Details" id="ln251" onclick="return ajaxRequest('<webratio:Link link="ln251" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln251', sourcePage: 'page66_miu8'}))" class=" linkCurrentAlternate" href="<webratio:Link link="ln251" position="index"/>">							
					Details</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
		 			<a title="Details" id="ln251" onclick="return ajaxRequest('<webratio:Link link="ln251" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln251', sourcePage: 'page66_miu8'}))" class=" linkCurrent" href="<webratio:Link link="ln251" position="index"/>">							
					Details</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
		 			<a title="Details" id="ln251" onclick="return ajaxRequest('<webratio:Link link="ln251" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln251', sourcePage: 'page66_miu8'}))" class=" linkAlternate" href="<webratio:Link link="ln251" position="index"/>">							
					Details</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln251', pageContext)}">
		 			<a title="Details" id="ln251" onclick="return ajaxRequest('<webratio:Link link="ln251" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln251', sourcePage: 'page66_miu8'}))" class=" link" href="<webratio:Link link="ln251" position="index"/>">							
					Details</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
			</c:if>
						</tr>
					</c:forEach>
				</table>
			</div>
		</div>
	</div>
</div>
</c:when>
<c:otherwise>
	<div class="frame">
	<div class="frame-title">Book List</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table>
				    <tr>
				      <td><bean:message key="nomorebookauthor"/></td>
				    </tr>
				</table>
			</div>
		</div>
	</div>
</div>
</c:otherwise>
</c:choose>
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
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>