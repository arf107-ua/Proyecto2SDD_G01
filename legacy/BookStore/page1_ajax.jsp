<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page1"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page1.do${wrAjax ? '#!ajax=true' : ''}" styleId="page1FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page1">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page1"/>
				<input type="hidden" name="ln4" value="<webratio:Link link="ln4"/>">
				<input type="hidden" name="ln5" value="<webratio:Link link="ln5"/>">
				<input type="hidden" name="ln160" value="<webratio:Link link="ln160"/>">
					<input type="hidden" name="ln160_sr" value="<webratio:Link link="ln160" selectiveRefresh="true"/>">
				<input type="hidden" name="ln97" value="<webratio:Link link="ln97"/>">
				<input type="hidden" name="ln54" value="<webratio:Link link="ln54"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page1"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('mpage1_customlocation_0', pageContext)}">
			<ControlData control="mpage1_customlocation_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><div class="wr-ajaxDiv" id="mpage1_grid_0"></div></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('mpage1_grid_0,mpage1_customlocation_0', pageContext)}">
			<ControlData control="mpage1_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="mpage1_cell_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mpage1_cell_0,mpage1_grid_0,mpage1_customlocation_0', pageContext)}">
			<ControlData control="mpage1_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau2a_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau2a_0,mpage1_cell_0,mpage1_grid_0,mpage1_customlocation_0', pageContext)}">
			<ControlData control="dau2a_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty dau2a) and (dau2a.dataSize gt 0)}">
	  <div class="plain ">
	  	<div class="plain DataUnit">
			<p>
				<bean:message key="Welcome"/> 
<c:out value="${dau2a.data.username}"/> 
			</p>
			<ul>
			<c:if test="${webratio:isTargetAccessible('ln4a', pageContext)}">
				  <li> <c:if test="${webratio:isTargetAccessible('ln4a', pageContext)}">
		 			<a title="Logout" id="ln4a"  href="<webratio:Link link="ln4a" position="index"/>">
					Logout</a>
	</c:if>
 </li>
			</c:if>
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
		<c:if test="${webratio:isLayoutRefreshed('page1_grid_0', pageContext)}">
			<ControlData control="page1_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page1_cell_0"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_8 alpha container_8 agrd_16">
				<div class="grid_8 alpha omega agrd_16">
					<div class="wr-ajaxDiv" id="page1_cell_12"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_8 alpha omega agrd_16">
					<div class="wr-ajaxDiv" id="page1_cell_24"></div>
				</div>
					<div class="clear"></div>
				</div>
				<div class="grid_4 omega agrd_8">
					<div class="wr-ajaxDiv" id="page1_cell_20"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page1_cell_0,page1_grid_0', pageContext)}">
			<ControlData control="page1_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="mssu46_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mssu46_0,page1_cell_0,page1_grid_0', pageContext)}">
			<ControlData control="mssu46_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty mssu46) and (mssu46.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Notifications</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu46.data}">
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
		<c:if test="${webratio:isLayoutRefreshed('page1_cell_12,page1_grid_0', pageContext)}">
			<ControlData control="page1_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu1_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu1_0,page1_cell_12,page1_grid_0', pageContext)}">
			<ControlData control="enu1_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Search Book</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu1Key" styleId="enu1Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu1" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								title
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld14" styleClass="wr-submitButtons:ln4,ln5  field" property="fld14" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld14"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								ISBN
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld1" styleClass="wr-submitButtons:ln4,ln5  field" property="fld1" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld1"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								author
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld9" styleClass="wr-submitButtons:ln4,ln5  field" property="fld9" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld9"/></span></td>
					 	</tr>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
			<c:if test="${webratio:isTargetAccessible('ln4', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln4', pageContext)}">
			<input title="Search" onclick="$('#page1FormBean')[0].target='_self'" class=" button"  id="button:ln4" name="button:ln4" type="submit" value="Search">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln5', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln5', pageContext)}">
			<input title="Show All" onclick="$('#page1FormBean')[0].target='_self'" class=" button"  id="button:ln5" name="button:ln5" type="submit" value="Show All">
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
</div></webratio:CollectScripts>
					<c:if test="${wrBoxed and not(empty inlineScripts)}">
							<script type="text/javascript">
								wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
									${inlineScripts}
								});
							</script>
					</c:if>]]>
			</ControlData>
		</c:if>
		<c:if test="${webratio:isLayoutRefreshed('page1_cell_24,page1_grid_0', pageContext)}">
			<ControlData control="page1_cell_24" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu3_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu3_0,page1_cell_24,page1_grid_0', pageContext)}">
			<ControlData control="pwu3_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty pwu3) and (pwu3.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Book List</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu3.scroller.of gt 10}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu3.scroller.current ne pwu3.scroller.first}">
							     	             <c:if test="${webratio:isTargetAccessible('pwu3First', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.First"/>" id="pwu3First" onclick="return ajaxRequest('<webratio:Link link="pwu3First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3First', sourcePage: 'page1'}))" class=" scroll" href="<webratio:Link link="pwu3First" position="index"/>">							
					<bean:message key="PowerIndex.First"/></a>
	</c:if>
								            </c:when>
								            <c:otherwise>
								           			<span><bean:message key="PowerIndex.First"/></span>
								           		</c:otherwise>
								        </c:choose>
								    </td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu3.scroller.current ne pwu3.scroller.previous}">
								    	         <c:if test="${webratio:isTargetAccessible('pwu3Previous', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Previous"/>" id="pwu3Previous" onclick="return ajaxRequest('<webratio:Link link="pwu3Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3Previous', sourcePage: 'page1'}))" class=" scroll" href="<webratio:Link link="pwu3Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
	</c:if>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu3.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu3.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu3.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu3.scroller.current ne pwu3.scroller.next}">
					    			    	     <c:if test="${webratio:isTargetAccessible('pwu3Next', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Next"/>" id="pwu3Next" onclick="return ajaxRequest('<webratio:Link link="pwu3Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3Next', sourcePage: 'page1'}))" class=" scroll" href="<webratio:Link link="pwu3Next" position="index"/>">							
					<bean:message key="PowerIndex.Next"/></a>
	</c:if>
					    		            </c:when>
						    	            <c:otherwise>
								           			<span><bean:message key="PowerIndex.Next"/></span>
						    	            </c:otherwise>
						    	        </c:choose>
								    </td>
								    <td class="scrollText">
								    	<c:choose>
					    		            <c:when test="${pwu3.scroller.current ne pwu3.scroller.last}">
						    		    	     <c:if test="${webratio:isTargetAccessible('pwu3Last', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Last"/>" id="pwu3Last" onclick="return ajaxRequest('<webratio:Link link="pwu3Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3Last', sourcePage: 'page1'}))" class=" scroll" href="<webratio:Link link="pwu3Last" position="index"/>">							
					<bean:message key="PowerIndex.Last"/></a>
	</c:if>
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
									    <c:forEach var="current" varStatus="status" items="${pwu3.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu3.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu3Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu3Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3Block', sourcePage: 'page1'}))">${current}</a>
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
						            cover
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu3att8', pageContext)}">
		 			<a title="isbn" id="pwu3att8" onclick="return ajaxRequest('<webratio:Link link="pwu3att8" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3att8', sourcePage: 'page1'}))" class=" sort" href="<webratio:Link link="pwu3att8" position="index"/>">							
					isbn</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu3att10', pageContext)}">
		 			<a title="title" id="pwu3att10" onclick="return ajaxRequest('<webratio:Link link="pwu3att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3att10', sourcePage: 'page1'}))" class=" sort" href="<webratio:Link link="pwu3att10" position="index"/>">							
					title</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu3att38', pageContext)}">
		 			<a title="published" id="pwu3att38" onclick="return ajaxRequest('<webratio:Link link="pwu3att38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3att38', sourcePage: 'page1'}))" class=" sort" href="<webratio:Link link="pwu3att38" position="index"/>">							
					published</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu3att17', pageContext)}">
		 			<a title="authors list" id="pwu3att17" onclick="return ajaxRequest('<webratio:Link link="pwu3att17" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu3att17', sourcePage: 'page1'}))" class=" sort" href="<webratio:Link link="pwu3att17" position="index"/>">							
					authors list</a>
	</c:if>
					        </th>
			<c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
<th class=" header"></th> 
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
<th class=" header"></th> 
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
<th class=" header"></th> 
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
<th class=" header"></th> 
			</c:if>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu3.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Show Related Reviews"/>
								</td>
								   <td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> blob">				
										<c:if test="${not (empty current.cover)}">
		<img border="0"  src="<webratio:BLOB value="${current.cover}"/>" alt="<c:out value="${current.cover.name}"/>" title="<c:out value="${current.cover.name}"/>"/> 
  </c:if>
								   </td>
								   <td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.isbn}"/>
								   </td>
								   <td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.title}"/>
								   </td>
								   <td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.published}"/>
								   </td>
								   <td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.authorsList}"/>
								   </td>
			<c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
									<td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu3.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
		 			<a title="Show Related Reviews" id="ln165" onclick="return ajaxRequest('<webratio:Link link="ln165" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln165', sourcePage: 'page1'}))" class=" linkCurrentAlternate" href="<webratio:Link link="ln165" position="index"/>">							
					Show Related Reviews</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
		 			<a title="Show Related Reviews" id="ln165" onclick="return ajaxRequest('<webratio:Link link="ln165" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln165', sourcePage: 'page1'}))" class=" linkCurrent" href="<webratio:Link link="ln165" position="index"/>">							
					Show Related Reviews</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
		 			<a title="Show Related Reviews" id="ln165" onclick="return ajaxRequest('<webratio:Link link="ln165" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln165', sourcePage: 'page1'}))" class=" linkAlternate" href="<webratio:Link link="ln165" position="index"/>">							
					Show Related Reviews</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln165', pageContext)}">
		 			<a title="Show Related Reviews" id="ln165" onclick="return ajaxRequest('<webratio:Link link="ln165" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln165', sourcePage: 'page1'}))" class=" link" href="<webratio:Link link="ln165" position="index"/>">							
					Show Related Reviews</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
									<td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu3.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
		 			<a title="Add Review" id="ln13" onclick="return ajaxRequest('<webratio:Link link="ln13" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln13', sourcePage: 'page1'}))" class=" linkCurrentAlternate" href="<webratio:Link link="ln13" position="index"/>">							
					Add Review</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
		 			<a title="Add Review" id="ln13" onclick="return ajaxRequest('<webratio:Link link="ln13" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln13', sourcePage: 'page1'}))" class=" linkCurrent" href="<webratio:Link link="ln13" position="index"/>">							
					Add Review</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
		 			<a title="Add Review" id="ln13" onclick="return ajaxRequest('<webratio:Link link="ln13" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln13', sourcePage: 'page1'}))" class=" linkAlternate" href="<webratio:Link link="ln13" position="index"/>">							
					Add Review</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln13', pageContext)}">
		 			<a title="Add Review" id="ln13" onclick="return ajaxRequest('<webratio:Link link="ln13" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln13', sourcePage: 'page1'}))" class=" link" href="<webratio:Link link="ln13" position="index"/>">							
					Add Review</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
									<td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu3.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
		 			<a title="Edit" id="ln141" class=" linkCurrentAlternate" href="<webratio:Link link="ln141" position="index"/>">
					Edit</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
		 			<a title="Edit" id="ln141" class=" linkCurrent" href="<webratio:Link link="ln141" position="index"/>">
					Edit</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
		 			<a title="Edit" id="ln141" class=" linkAlternate" href="<webratio:Link link="ln141" position="index"/>">
					Edit</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln141', pageContext)}">
		 			<a title="Edit" id="ln141" class=" link" href="<webratio:Link link="ln141" position="index"/>">
					Edit</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
									<td class=" value<c:if test="${pwu3.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu3.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
		 			<a title="Delete" id="ln6" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln6" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln6', sourcePage: 'page1'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkCurrentAlternate" href="<webratio:Link link="ln6" position="index"/>">							
					Delete</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
		 			<a title="Delete" id="ln6" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln6" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln6', sourcePage: 'page1'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkCurrent" href="<webratio:Link link="ln6" position="index"/>">							
					Delete</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
		 			<a title="Delete" id="ln6" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln6" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln6', sourcePage: 'page1'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkAlternate" href="<webratio:Link link="ln6" position="index"/>">							
					Delete</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln6', pageContext)}">
		 			<a title="Delete" id="ln6" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln6" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln6', sourcePage: 'page1'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" link" href="<webratio:Link link="ln6" position="index"/>">							
					Delete</a>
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
		<c:if test="${webratio:isLayoutRefreshed('page1_cell_20,page1_grid_0', pageContext)}">
			<ControlData control="page1_cell_20" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu16_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu16_0,page1_cell_20,page1_grid_0', pageContext)}">
			<ControlData control="enu16_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr14', null, pageContext)}">
<div class="frame">
	<div class="frame-title">Book Information</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu16Key" styleId="enu16Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu16" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								ISBN * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld50" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld50" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld50"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								description * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:textarea styleId="fld51" styleClass=" field" cols="35" rows="8" property="fld51" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld51"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								title * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld52" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld52" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld52"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								list price * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld53_locale" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld53_locale" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld53_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								highlighted
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<div>
					<html:radio styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld54_locale" value="true" disabled="false"/>
					<bean:message key="boolean.yes"/>
					<html:radio styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld54_locale" value="false" disabled="false"/>
					<bean:message key="boolean.no"/>
				</div>
		<c:if test="false">
			<html:hidden property="fld54_locale"/>
		</c:if>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld54_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								discount
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld55_locale" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld55_locale" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld55_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								language * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld56" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld56" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld56"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								pages * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld57" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld57" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld57"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								year * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld58" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld58" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld58"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								authorsList * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld59" styleClass="wr-submitButtons:ln160,ln97,ln54  field" property="fld59" readonly="false"/><script type="text/javascript">
				jQuery(function($) {
					$(document.getElementById("fld59")).wrAutocomplete({
						wrTokens: [","],
						minLength: 2,
						wrAction: "<webratio:Link link="ln54" escapeXml="false"/>,page1FormBean,button:ln54"
					});
						$("<span>").addClass("wr-indicator").insertAfter("#fld59");
				});
			</script>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld59"/></span></td>
					 	</tr>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
			<c:if test="${webratio:isTargetAccessible('ln160', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln160', pageContext)}">
 			<input title="Save" onclick="return ajaxRequest('page1FormBean', $H({isForm: true, pressedLink: 'button:ln160', selectiveRefresh: true, sourcePage: 'page1'})) " class=" button"  id="button:ln160" name="button:ln160" type="submit" value="Save">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln97', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln97', pageContext)}">
			<input title="Cancel" onclick="$('#page1FormBean')[0].target='_self'" class=" button"  id="button:ln97" name="button:ln97" type="submit" value="Cancel">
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
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>