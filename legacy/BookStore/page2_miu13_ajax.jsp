<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page2"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page2_miu13.do${wrAjax ? '#!ajax=true' : ''}" styleId="page2_miu13FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page2_miu13">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page2_miu13"/>
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page2"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('page2_grid_0', pageContext)}">
			<ControlData control="page2_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_0"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_12"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_24"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_36"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page2_cell_0,page2_grid_0', pageContext)}">
			<ControlData control="page2_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="mssu4_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mssu4_0,page2_cell_0,page2_grid_0', pageContext)}">
			<ControlData control="mssu4_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr11', null, pageContext)}">
<c:if test="${not(empty mssu4) and (mssu4.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Notifications</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu4.data}">
						<c:set var="index" value="${status.index}"/>
							<td class="value">
								<c:out value="${current}"/>
							</td>
					</c:forEach>
					</tr>
				</table>
			</div>
		</div>
	</div>
</div>
</c:if>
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
		<c:if test="${webratio:isLayoutRefreshed('page2_cell_12,page2_grid_0', pageContext)}">
			<ControlData control="page2_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau5_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau5_0,page2_cell_12,page2_grid_0', pageContext)}">
			<ControlData control="dau5_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr11', null, pageContext)}">
<c:if test="${not(empty dau5) and (dau5.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Order Information</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain DataUnit">
			    <table>
							<tr class="row">
			        		  	<th class=" header">date</th>
			        		  	<td class=" value timestamp"><fmt:formatDate value="${dau5.data.date}" pattern="${timestampPattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">full name</th>
			        		  	<td class=" value string"><c:out value="${dau5.data.fullName}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">total amount</th>
			        		  	<td class=" value float"><fmt:formatNumber value="${dau5.data.totalAmount}" pattern="${sbt1Pattern}"/></td>
			        		</tr>
				  <tr>
				  <td colspan="6">
			           <table>
			               <tr>
			<c:if test="${webratio:isTargetAccessible('ln74', pageContext)}">
			                 <td class="link"> <c:if test="${webratio:isTargetAccessible('ln74', pageContext)}">
				<input title="Close" id="ln74" class=" link"  type="button" value="Close" onclick="return ajaxRequest('<webratio:Link link="ln74" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln74', sourcePage: 'page2_miu13'}))">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln76', pageContext)}">
			                 <td class="link"> <c:if test="${webratio:isTargetAccessible('ln76', pageContext)}">
				<input title="Export Order To PDF" id="ln76" class=" link"  type="button" value="Export Order To PDF" onclick="return ajaxRequest('<webratio:Link link="ln76" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln76', sourcePage: 'page2_miu13'}))">
	</c:if>
 </td>
			</c:if>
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
		<c:if test="${webratio:isLayoutRefreshed('page2_cell_24,page2_grid_0', pageContext)}">
			<ControlData control="page2_cell_24" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau6_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau6_0,page2_cell_24,page2_grid_0', pageContext)}">
			<ControlData control="dau6_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${not(webratio:evaluateCondition('cexpr11', null, pageContext))}">
<c:if test="${not(empty dau6) and (dau6.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Details</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain DataUnit">
			    <table>
							<tr class="row">
			        		  	<th class=" header">oid</th>
			        		  	<td class=" value integer"><fmt:formatNumber value="${dau6.data.oid}" pattern="${integerPattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">date</th>
			        		  	<td class=" value timestamp"><fmt:formatDate value="${dau6.data.date}" pattern="${timestampPattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">total amount</th>
			        		  	<td class=" value float"><fmt:formatNumber value="${dau6.data.totalAmount}" pattern="${sbt1Pattern}"/></td>
			        		</tr>
				  <tr>
				  <td colspan="6">
			           <table>
			               <tr>
			                 <td class="link"> <input title="Confirm" id="ln17" class=" link"  type="button" value="Confirm" onclick="return ajaxRequest('<webratio:Link link="ln17" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln17', sourcePage: 'page2_miu13'}))">
 </td>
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
		<c:if test="${webratio:isLayoutRefreshed('page2_cell_36,page2_grid_0', pageContext)}">
			<ControlData control="page2_cell_36" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu10_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu10_0,page2_cell_36,page2_grid_0', pageContext)}">
			<ControlData control="pwu10_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${not(webratio:evaluateCondition('cexpr11', null, pageContext))}">
<c:if test="${not(empty pwu10) and (pwu10.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">My Books</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table border="0" cellspacing="1" cellpadding="2">
						<!-- begin header -->
						<tr>
							<th class=" header"></th>
					        <th nowrap="nowrap" class=" header">
						            cover (thumbnail)
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="title" id="pwu10att20" onclick="return ajaxRequest('<webratio:Link link="pwu10att20" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu10att20', sourcePage: 'page2_miu13'}))" class=" sort" href="<webratio:Link link="pwu10att20" position="index"/>">							
					title</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="unitary amount" id="pwu10att32" onclick="return ajaxRequest('<webratio:Link link="pwu10att32" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu10att32', sourcePage: 'page2_miu13'}))" class=" sort" href="<webratio:Link link="pwu10att32" position="index"/>">							
					unitary amount</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="partial amount" id="pwu10att46" onclick="return ajaxRequest('<webratio:Link link="pwu10att46" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu10att46', sourcePage: 'page2_miu13'}))" class=" sort" href="<webratio:Link link="pwu10att46" position="index"/>">							
					partial amount</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <a title="quantity" id="pwu10att56" onclick="return ajaxRequest('<webratio:Link link="pwu10att56" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu10att56', sourcePage: 'page2_miu13'}))" class=" sort" href="<webratio:Link link="pwu10att56" position="index"/>">							
					quantity</a>
					        </th>
<th class=" header"></th> 
<th class=" header"></th> 
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu10.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="(-)"/>
								</td>
								   <td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> blob">				
										<c:if test="${not (empty current.coverThumbnail)}">
		<img border="0"  src="<webratio:BLOB value="${current.coverThumbnail}"/>" alt="<c:out value="${current.coverThumbnail.name}"/>" title="<c:out value="${current.coverThumbnail.name}"/>"/> 
  </c:if>
								   </td>
								   <td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.title}"/>
								   </td>
								   <td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> float">				
										<fmt:formatNumber value="${current.unitaryAmount}" pattern="${sbt1Pattern}"/>
								   </td>
								   <td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> float">				
										<fmt:formatNumber value="${current.partialAmount}" pattern="${sbt1Pattern}"/>
								   </td>
								   <td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> integer">				
										<fmt:formatNumber value="${current.quantity}" pattern="${integerPattern}"/>
								   </td>
									<td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu10.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <input title="(-)" id="ln18" class=" linkCurrentAlternate"  type="button" value="(-)" onclick="return ajaxRequest('<webratio:Link link="ln18" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln18', sourcePage: 'page2_miu13'}))">
														</c:when>
														<c:otherwise>
															 <input title="(-)" id="ln18" class=" linkCurrent"  type="button" value="(-)" onclick="return ajaxRequest('<webratio:Link link="ln18" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln18', sourcePage: 'page2_miu13'}))">
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <input title="(-)" id="ln18" class=" linkAlternate"  type="button" value="(-)" onclick="return ajaxRequest('<webratio:Link link="ln18" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln18', sourcePage: 'page2_miu13'}))">
														</c:when>
														<c:otherwise>
															 <input title="(-)" id="ln18" class=" link"  type="button" value="(-)" onclick="return ajaxRequest('<webratio:Link link="ln18" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln18', sourcePage: 'page2_miu13'}))">
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
									<td class=" value<c:if test="${pwu10.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu10.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <input title="(+)" id="ln20" class=" linkCurrentAlternate"  type="button" value="(+)" onclick="return ajaxRequest('<webratio:Link link="ln20" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln20', sourcePage: 'page2_miu13'}))">
														</c:when>
														<c:otherwise>
															 <input title="(+)" id="ln20" class=" linkCurrent"  type="button" value="(+)" onclick="return ajaxRequest('<webratio:Link link="ln20" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln20', sourcePage: 'page2_miu13'}))">
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <input title="(+)" id="ln20" class=" linkAlternate"  type="button" value="(+)" onclick="return ajaxRequest('<webratio:Link link="ln20" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln20', sourcePage: 'page2_miu13'}))">
														</c:when>
														<c:otherwise>
															 <input title="(+)" id="ln20" class=" link"  type="button" value="(+)" onclick="return ajaxRequest('<webratio:Link link="ln20" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln20', sourcePage: 'page2_miu13'}))">
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
						</tr>
					</c:forEach>
				</table>
			</div>
		</div>
	</div>
</div>
</c:if>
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