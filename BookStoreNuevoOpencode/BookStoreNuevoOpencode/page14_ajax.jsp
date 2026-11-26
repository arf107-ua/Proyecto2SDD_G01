<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page14"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page14.do${wrAjax ? '#!ajax=true' : ''}" styleId="page14FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page14">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page14"/>
				<input type="hidden" name="ln103" value="<webratio:Link link="ln103"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page14"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('mpage3_customlocation_0', pageContext)}">
			<ControlData control="mpage3_customlocation_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><div class="wr-ajaxDiv" id="mpage3_grid_0"></div></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('mpage3_grid_0,mpage3_customlocation_0', pageContext)}">
			<ControlData control="mpage3_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="mpage3_cell_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mpage3_cell_0,mpage3_grid_0,mpage3_customlocation_0', pageContext)}">
			<ControlData control="mpage3_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau1a_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau1a_0,mpage3_cell_0,mpage3_grid_0,mpage3_customlocation_0', pageContext)}">
			<ControlData control="dau1a_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty dau1a) and (dau1a.dataSize gt 0)}">
	  <div class="plain ">
	  	<div class="plain DataUnit">
			<p>
				<bean:message key="Welcome"/> 
<c:out value="${dau1a.data.username}"/> 
			</p>
			<ul>
				  <li> <a title="Logout" id="ln2a"  href="<webratio:Link link="ln2a" position="index"/>">
					Logout</a>
 </li>
			</ul>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_grid_0', pageContext)}">
			<ControlData control="page14_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page14_cell_0"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_6 alpha agrd_12">
					<div class="wr-ajaxDiv" id="page14_cell_12"></div>
				</div>
				<div class="grid_6 omega agrd_12">
					<div class="wr-ajaxDiv" id="page14_cell_18"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_cell_0,page14_grid_0', pageContext)}">
			<ControlData control="page14_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="gctu2_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('gctu2_0,page14_cell_0,page14_grid_0', pageContext)}">
			<ControlData control="gctu2_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr4', null, pageContext)}">
<div class="frame">
	<div class="frame-title">Operations</div>
	<div class="frame-content">
  <div class="plain ">
    <div class="plain NoOpContentUnit">
      <table align="center">
        <tr>
           <td>
             <table>
                 <tr>
                 <td nowrap="nowrap">
                    <a title="My Cart" id="ln44" onclick="return ajaxRequest('<webratio:Link link="ln44" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln44', sourcePage: 'page14'}))" class=" link" href="<webratio:Link link="ln44" position="index"/>">							
					My Cart</a>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_cell_12,page14_grid_0', pageContext)}">
			<ControlData control="page14_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="hinu1_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('hinu1_0,page14_cell_12,page14_grid_0', pageContext)}">
			<ControlData control="hinu1_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty hinu1) and (hinu1.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Categories</div>
	<div class="frame-content">
		<% { int levelVisibleLinks = 0; %>
		<div class="plain ">
			<div class="plain HierarchicalIndexUnit">
                    <c:if test="${hinu1.scroller.of gt 20}">
                        <table border="0" cellspacing="1" cellpadding="2">
                            <tr> 
	                                <td class="scrollText">
	                                        <c:choose>
	                                            <c:when test="${hinu1.scroller.current ne hinu1.scroller.first}">
	                                                 <a title="<bean:message key="HierarchicalIndex.First"/>" id="hinu1First" onclick="return ajaxRequest('<webratio:Link link="hinu1First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'hinu1First', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="hinu1First" position="index"/>">							
					<bean:message key="HierarchicalIndex.First"/></a>
	                                            </c:when>
	                                            <c:otherwise>
	                                                    <span><bean:message key="HierarchicalIndex.First"/></span>
	                                            </c:otherwise>
	                                        </c:choose>
	                                </td>
	                                <td class="scrollText">
	                                        <c:choose>
	                                            <c:when test="${hinu1.scroller.current ne hinu1.scroller.previous}">
	                                                 <a title="<bean:message key="HierarchicalIndex.Previous"/>" id="hinu1Previous" onclick="return ajaxRequest('<webratio:Link link="hinu1Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'hinu1Previous', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="hinu1Previous" position="index"/>">							
					<bean:message key="HierarchicalIndex.Previous"/></a>
	                                            </c:when>
	                                            <c:otherwise>
	                                                    <span><bean:message key="HierarchicalIndex.Previous"/></span>
	                                            </c:otherwise>
	                                        </c:choose>
	                                </td>
                                <td class="scrollText" nowrap>${hinu1.scroller.from} <bean:message key="HierarchicalIndex.To"/> ${hinu1.scroller.to} <bean:message key="HierarchicalIndex.Of"/> ${hinu1.scroller.of}</td>
	                                <td class="scrollText">
	                                        <c:choose>
	                                            <c:when test="${hinu1.scroller.current ne hinu1.scroller.next}">
	                                                 <a title="<bean:message key="HierarchicalIndex.Next"/>" id="hinu1Next" onclick="return ajaxRequest('<webratio:Link link="hinu1Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'hinu1Next', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="hinu1Next" position="index"/>">							
					<bean:message key="HierarchicalIndex.Next"/></a>
	                                            </c:when>
	                                            <c:otherwise>
	                                                    <span><bean:message key="HierarchicalIndex.Next"/></span>
	                                            </c:otherwise>
	                                        </c:choose>
	                                </td>
	                                <td class="scrollText">
	                                        <c:choose>
	                                            <c:when test="${hinu1.scroller.current ne hinu1.scroller.last}">
	                                                 <a title="<bean:message key="HierarchicalIndex.Last"/>" id="hinu1Last" onclick="return ajaxRequest('<webratio:Link link="hinu1Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'hinu1Last', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="hinu1Last" position="index"/>">							
					<bean:message key="HierarchicalIndex.Last"/></a>
	                                            </c:when>
	                                            <c:otherwise>
	                                                    <span><bean:message key="HierarchicalIndex.Last"/></span>
	                                            </c:otherwise>
	                                        </c:choose>
	                                </td>
                            </tr>
	                            <tr>  
	                                <td colspan="5" class="scrollText"> 
	                                        <span><bean:message key="HierarchicalIndex.Jump"/></span>
	                                        <c:forEach var="current" varStatus="status" items="${hinu1.scroller.blocks}">
	                                            <c:set var="index" value="${status.index}"/>
	                                            <span class="jump">
	                                                <c:choose>
	                                                    <c:when test="${current ne hinu1.scroller.current}">
	                                                        <a class=" link" href="<webratio:Link escapeXml="true" link="hinu1Block" position="index"/>" onclick="return ajaxRequest('<webratio:Link link="hinu1Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'hinu1Block', sourcePage: 'page14'}))">${current}</a>
	                                                    </c:when>
	                                                    <c:otherwise>
	                                                        ${current}
	                                                    </c:otherwise>
	                                                </c:choose>
	                                            </span>
	                                        </c:forEach> 
	                                </td>
	                            </tr>
                        </table>
                    </c:if>
				<table cellpadding="1" cellspacing="1">
					<c:forEach var="level1current" varStatus="level1status" items="${hinu1.data}">
						<c:set var="level1" value="${level1status.index}" />
						<c:choose>
						   <c:when test="${hinu1.currentIndex eq level1}"><c:set var="currentCSS" value="Current"/></c:when>
						   <c:otherwise><c:set var="currentCSS" value=""/></c:otherwise>   
						</c:choose>						
						<tr class="row${currentCSS}">
								<td>
  										  <a href="<webratio:Link escapeXml="true" link="ln58" position="level1"/>" class=" link"  onclick="">
										<img src="WRResources/spacer.gif" class="bullet" border="0" />
										  </a>
								</td>
									<th nowrap="nowrap" class=" header">
										category
									</th>
								<td class=" value string">
										  <a href="<webratio:Link escapeXml="true" link="ln58" position="level1"/>" class=" link"  onclick="">
										  <c:out value="${level1current.category}"/>
										  </a>
								</td>
								     <td nowrap="nowrap">
								     	 <a title="Related Categories" id="ln63" onclick="return ajaxRequest('<webratio:Link link="ln63" position="level1" selectiveRefresh="true"/>', $H({pressedLink: 'ln63', sourcePage: 'page14'}))" class=" link" href="<webratio:Link link="ln63" position="level1"/>">							
					Related Categories</a>
								     </td>
						</tr>
					</c:forEach>
				</table>
			</div>
		</div>
		<% } %>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_cell_18,page14_grid_0', pageContext)}">
			<ControlData control="page14_cell_18" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="page14_grid_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_grid_1,page14_cell_18,page14_grid_0', pageContext)}">
			<ControlData control="page14_grid_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="page14_cell_19"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page14_cell_19,page14_grid_1,page14_cell_18,page14_grid_0', pageContext)}">
			<ControlData control="page14_cell_19" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu7_0"></div>
	<div class="wr-ajaxDiv" id="pwu8_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu7_0,page14_cell_19,page14_grid_1,page14_cell_18,page14_grid_0', pageContext)}">
			<ControlData control="pwu7_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr3', null, pageContext)}">
<c:if test="${not(empty pwu7) and (pwu7.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Highlighted Books</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table border="0" cellspacing="1" cellpadding="2">
						<!-- begin header -->
						<tr>
							<th class=" header"></th>
					        <th nowrap="nowrap" class=" header">
						             <a title="title" id="pwu7att10" onclick="return ajaxRequest('<webratio:Link link="pwu7att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu7att10', sourcePage: 'page14'}))" class=" sort" href="<webratio:Link link="pwu7att10" position="index"/>">							
					title</a>
					        </th>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu7.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
						        <td class=" link<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<a href="<webratio:Link escapeXml="true" link="ln67" position="index"/>" class="link<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="" >
						            <img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Details"/>					
										</a>
							    </td>
								   <td class=" link<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">
										<a href="<webratio:Link escapeXml="true" link="ln67" position="index"/>" class=" link<c:if test="${pwu7.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="" >
									<c:out value="${current.title}"/>
										</a>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu8_0,page14_cell_19,page14_grid_1,page14_cell_18,page14_grid_0', pageContext)}">
			<ControlData control="pwu8_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr10', null, pageContext)}">
<c:choose>
<c:when test="${not(empty pwu8) and (pwu8.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Book List</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu8.scroller.of gt 20}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu8.scroller.current ne pwu8.scroller.first}">
							     	             <a title="<bean:message key="PowerIndex.First"/>" id="pwu8First" onclick="return ajaxRequest('<webratio:Link link="pwu8First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8First', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="pwu8First" position="index"/>">							
					<bean:message key="PowerIndex.First"/></a>
								            </c:when>
								            <c:otherwise>
								           			<span><bean:message key="PowerIndex.First"/></span>
								           		</c:otherwise>
								        </c:choose>
								    </td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu8.scroller.current ne pwu8.scroller.previous}">
								    	         <a title="<bean:message key="PowerIndex.Previous"/>" id="pwu8Previous" onclick="return ajaxRequest('<webratio:Link link="pwu8Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8Previous', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="pwu8Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu8.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu8.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu8.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu8.scroller.current ne pwu8.scroller.next}">
					    			    	     <a title="<bean:message key="PowerIndex.Next"/>" id="pwu8Next" onclick="return ajaxRequest('<webratio:Link link="pwu8Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8Next', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="pwu8Next" position="index"/>">							
					<bean:message key="PowerIndex.Next"/></a>
					    		            </c:when>
						    	            <c:otherwise>
								           			<span><bean:message key="PowerIndex.Next"/></span>
						    	            </c:otherwise>
						    	        </c:choose>
								    </td>
								    <td class="scrollText">
								    	<c:choose>
					    		            <c:when test="${pwu8.scroller.current ne pwu8.scroller.last}">
						    		    	     <a title="<bean:message key="PowerIndex.Last"/>" id="pwu8Last" onclick="return ajaxRequest('<webratio:Link link="pwu8Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8Last', sourcePage: 'page14'}))" class=" scroll" href="<webratio:Link link="pwu8Last" position="index"/>">							
					<bean:message key="PowerIndex.Last"/></a>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Last"/></span>
							               </c:otherwise>
							            </c:choose>
								    </td>
						   </tr>
							   <tr>  
								    <td colspan="5" class="scrollText"> 
									    <span><bean:message key="PowerIndex.Jump"/></span>
									    <c:forEach var="current" varStatus="status" items="${pwu8.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu8.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu8Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu8Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8Block', sourcePage: 'page14'}))">${current}</a>
									        </c:when>
									        <c:otherwise>
									          ${current}
									        </c:otherwise>
									      </c:choose>
									      </span>
								    	</c:forEach> 
								    </td>
							   </tr>
						 </table>
					</c:if>
				<table border="0" cellspacing="1" cellpadding="2">
						<!-- begin header -->
						<tr>
							<th class=" header"></th>
					        <th nowrap="nowrap" class=" header">
						             <a title="title" id="pwu8att10" onclick="return ajaxRequest('<webratio:Link link="pwu8att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu8att10', sourcePage: 'page14'}))" class=" sort" href="<webratio:Link link="pwu8att10" position="index"/>">							
					title</a>
					        </th>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu8.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
						        <td class=" link<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<a href="<webratio:Link escapeXml="true" link="ln68" position="index"/>" class="link<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="" >
						            <img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Details"/>					
										</a>
							    </td>
								   <td class=" link<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">
										<a href="<webratio:Link escapeXml="true" link="ln68" position="index"/>" class=" link<c:if test="${pwu8.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" onclick="" >
									<c:out value="${current.title}"/>
										</a>
								   </td>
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
				      <td><bean:message key="nobooks"/></td>
				    </tr>
				</table>
			</div>
		</div>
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
		<c:if test="${webratio:isLayoutRefreshed('mpage3_customlocation_1', pageContext)}">
			<ControlData control="mpage3_customlocation_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><div class="wr-ajaxDiv" id="mpage3_grid_1"></div></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('mpage3_grid_1,mpage3_customlocation_1', pageContext)}">
			<ControlData control="mpage3_grid_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="mpage3_cell_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mpage3_cell_1,mpage3_grid_1,mpage3_customlocation_1', pageContext)}">
			<ControlData control="mpage3_cell_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu4_0"></div>
	<div class="wr-ajaxDiv" id="mssu6_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu4_0,mpage3_cell_1,mpage3_grid_1,mpage3_customlocation_1', pageContext)}">
			<ControlData control="enu4_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr7', null, pageContext)}">
<div class="frame">
	<div class="frame-title">Login</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu4" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								username * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld31" styleClass="wr-submitButtons:ln103  field" property="fld31" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld31"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								password * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<input type="password" autocomplete="off" id="fld32" size="25" class="wr-submitButtons:ln103  field" name="fld32" 
		/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld32"/></span></td>
					 	</tr>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
					  <td> <input title="Login" onclick="$('#page14FormBean')[0].target='_self'" class=" button"  id="button:ln103" name="button:ln103" type="submit" value="Login">
 </td>
					</tr>
				    </table>
				   </td>
			   </tr>
		  </table>
		</div>
	</div>
</div>
</div></c:if></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('mssu6_0,mpage3_cell_1,mpage3_grid_1,mpage3_customlocation_1', pageContext)}">
			<ControlData control="mssu6_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr7', null, pageContext)}">
<c:if test="${not(empty mssu6) and (mssu6.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Registration</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu6.data}">
						<c:set var="index" value="${status.index}"/>
							<td class="value">
								<c:out value="${current}"/>
							</td>
					</c:forEach>
							</tr>
							<tr>
						<td>
							<table>
								<tr>
											<td>
												 <a title="Sign Up" id="ln104" class=" link" href="<webratio:Link link="ln104" position="index"/>">
					Sign Up</a>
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
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>