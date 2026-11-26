<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page43"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page43.do${wrAjax ? '#!ajax=true' : ''}" styleId="page43FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page43">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page43"/>
				<input type="hidden" name="ln196" value="<webratio:Link link="ln196"/>">
				<input type="hidden" name="ln197" value="<webratio:Link link="ln197"/>">
				<input type="hidden" name="ln65" value="<webratio:Link link="ln65"/>">
				<input type="hidden" name="ln23" value="<webratio:Link link="ln23"/>">
					<input type="hidden" name="ln23_sr" value="<webratio:Link link="ln23" selectiveRefresh="true"/>">
				<input type="hidden" name="ln57" value="<webratio:Link link="ln57"/>">
				<input type="hidden" name="ln59" value="<webratio:Link link="ln59"/>">
				<input type="hidden" name="ln25" value="<webratio:Link link="ln25"/>">
					<input type="hidden" name="ln25_sr" value="<webratio:Link link="ln25" selectiveRefresh="true"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page43"/>]]>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_grid_0', pageContext)}">
			<ControlData control="page43_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_6 alpha agrd_12">
					<div class="wr-ajaxDiv" id="page43_cell_0"></div>
				</div>
				<div class="grid_6 omega agrd_12">
					<div class="wr-ajaxDiv" id="page43_cell_7"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_cell_0,page43_grid_0', pageContext)}">
			<ControlData control="page43_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="page43_grid_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_grid_1,page43_cell_0,page43_grid_0', pageContext)}">
			<ControlData control="page43_grid_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="page43_cell_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_cell_1,page43_grid_1,page43_cell_0,page43_grid_0', pageContext)}">
			<ControlData control="page43_cell_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu26_0"></div>
	<div class="wr-ajaxDiv" id="pwu15_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu26_0,page43_cell_1,page43_grid_1,page43_cell_0,page43_grid_0', pageContext)}">
			<ControlData control="enu26_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Search Book</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu26Key" styleId="enu26Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu26" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								title
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld107" styleClass="wr-submitButtons:ln196,ln197  field" property="fld107" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld107"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								isbn
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld106" styleClass="wr-submitButtons:ln196,ln197  field" property="fld106" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld106"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								author
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld108" styleClass="wr-submitButtons:ln196,ln197  field" property="fld108" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld108"/></span></td>
					 	</tr>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
			<c:if test="${webratio:isTargetAccessible('ln196', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln196', pageContext)}">
			<input title="Search" onclick="$('#page43FormBean')[0].target='_self'" class=" button"  id="button:ln196" name="button:ln196" type="submit" value="Search">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln197', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln197', pageContext)}">
			<input title="Show All" onclick="$('#page43FormBean')[0].target='_self'" class=" button"  id="button:ln197" name="button:ln197" type="submit" value="Show All">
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
		<c:if test="${webratio:isLayoutRefreshed('pwu15_0,page43_cell_1,page43_grid_1,page43_cell_0,page43_grid_0', pageContext)}">
			<ControlData control="pwu15_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:choose>
<c:when test="${not(empty pwu15) and (pwu15.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Book List</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu15.scroller.of gt 10}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu15.scroller.current ne pwu15.scroller.first}">
							     	             <c:if test="${webratio:isTargetAccessible('pwu15First', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.First"/>" id="pwu15First" onclick="return ajaxRequest('<webratio:Link link="pwu15First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15First', sourcePage: 'page43'}))" class=" scroll" href="<webratio:Link link="pwu15First" position="index"/>">							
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
							                <c:when test="${pwu15.scroller.current ne pwu15.scroller.previous}">
								    	         <c:if test="${webratio:isTargetAccessible('pwu15Previous', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Previous"/>" id="pwu15Previous" onclick="return ajaxRequest('<webratio:Link link="pwu15Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15Previous', sourcePage: 'page43'}))" class=" scroll" href="<webratio:Link link="pwu15Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
	</c:if>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu15.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu15.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu15.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu15.scroller.current ne pwu15.scroller.next}">
					    			    	     <c:if test="${webratio:isTargetAccessible('pwu15Next', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Next"/>" id="pwu15Next" onclick="return ajaxRequest('<webratio:Link link="pwu15Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15Next', sourcePage: 'page43'}))" class=" scroll" href="<webratio:Link link="pwu15Next" position="index"/>">							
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
					    		            <c:when test="${pwu15.scroller.current ne pwu15.scroller.last}">
						    		    	     <c:if test="${webratio:isTargetAccessible('pwu15Last', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Last"/>" id="pwu15Last" onclick="return ajaxRequest('<webratio:Link link="pwu15Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15Last', sourcePage: 'page43'}))" class=" scroll" href="<webratio:Link link="pwu15Last" position="index"/>">							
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
									    <c:forEach var="current" varStatus="status" items="${pwu15.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu15.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu15Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu15Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15Block', sourcePage: 'page43'}))">${current}</a>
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
						             <c:if test="${webratio:isTargetAccessible('pwu15att8', pageContext)}">
		 			<a title="isbn" id="pwu15att8" onclick="return ajaxRequest('<webratio:Link link="pwu15att8" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15att8', sourcePage: 'page43'}))" class=" sort" href="<webratio:Link link="pwu15att8" position="index"/>">							
					isbn</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu15att10', pageContext)}">
		 			<a title="title" id="pwu15att10" onclick="return ajaxRequest('<webratio:Link link="pwu15att10" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15att10', sourcePage: 'page43'}))" class=" sort" href="<webratio:Link link="pwu15att10" position="index"/>">							
					title</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu15att38', pageContext)}">
		 			<a title="published" id="pwu15att38" onclick="return ajaxRequest('<webratio:Link link="pwu15att38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15att38', sourcePage: 'page43'}))" class=" sort" href="<webratio:Link link="pwu15att38" position="index"/>">							
					published</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						             <c:if test="${webratio:isTargetAccessible('pwu15att17', pageContext)}">
		 			<a title="authors list" id="pwu15att17" onclick="return ajaxRequest('<webratio:Link link="pwu15att17" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu15att17', sourcePage: 'page43'}))" class=" sort" href="<webratio:Link link="pwu15att17" position="index"/>">							
					authors list</a>
	</c:if>
					        </th>
			<c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
<th class=" header"></th> 
			</c:if>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu15.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Edit"/>
								</td>
								   <td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> blob">				
										<c:if test="${not (empty current.cover)}">
		<img border="0"  src="<webratio:BLOB value="${current.cover}"/>" alt="<c:out value="${current.cover.name}"/>" title="<c:out value="${current.cover.name}"/>"/> 
  </c:if>
								   </td>
								   <td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.isbn}"/>
								   </td>
								   <td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.title}"/>
								   </td>
								   <td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.published}"/>
								   </td>
								   <td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.authorsList}"/>
								   </td>
			<c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
									<td class=" value<c:if test="${pwu15.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu15.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
		 			<a title="Edit" id="ln53" class=" linkCurrentAlternate" href="<webratio:Link link="ln53" position="index"/>">
					Edit</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
		 			<a title="Edit" id="ln53" class=" linkCurrent" href="<webratio:Link link="ln53" position="index"/>">
					Edit</a>
	</c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
		 			<a title="Edit" id="ln53" class=" linkAlternate" href="<webratio:Link link="ln53" position="index"/>">
					Edit</a>
	</c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:isTargetAccessible('ln53', pageContext)}">
		 			<a title="Edit" id="ln53" class=" link" href="<webratio:Link link="ln53" position="index"/>">
					Edit</a>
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
				      <td><bean:message key="nobooks"/></td>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="page43_cell_7" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="page43_grid_2"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_grid_2,page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="page43_grid_2" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="page43_cell_8"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page43_cell_8,page43_grid_2,page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="page43_cell_8" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="mssu45_0"></div>
	<div class="wr-ajaxDiv" id="gctu4_0"></div>
	<div class="wr-ajaxDiv" id="enu3_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mssu45_0,page43_cell_8,page43_grid_2,page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="mssu45_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty mssu45) and (mssu45.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Notifications</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu45.data}">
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
		<c:if test="${webratio:isLayoutRefreshed('gctu4_0,page43_cell_8,page43_grid_2,page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="gctu4_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Operations</div>
	<div class="frame-content">
  <div class="plain ">
    <div class="plain NoOpContentUnit">
      <table align="left">
        <tr>
           <td>
             <table>
                 <tr>
			<c:if test="${webratio:isTargetAccessible('ln70', pageContext)}">
                 <td nowrap="nowrap">
                    <c:if test="${webratio:isTargetAccessible('ln70', pageContext)}">
		 			<a title="New Book" id="ln70" class=" link" href="<webratio:Link link="ln70" position="index"/>">
					New Book</a>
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
		<c:if test="${webratio:isLayoutRefreshed('enu3_0,page43_cell_8,page43_grid_2,page43_cell_7,page43_grid_0', pageContext)}">
			<ControlData control="enu3_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Book Information</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu3Key" styleId="enu3Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu3" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								isbn * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld4" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld4" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld4"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								title * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld6" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld6" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld6"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								description * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:textarea styleId="fld5" styleClass=" field" cols="35" rows="8" property="fld5" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld5"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								cover * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:hidden property="fld18_preload"/>
			<html:file styleId="fld18" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld18" disabled="false" size="25"/>
		<c:if test="${not(empty page43FormBean.map.fld18_preload)}">
		  <table>
		    <tr>
		      <td>
		        <html:checkbox styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld18_clear" disabled="false"/> clear <a target="blank" href="<webratio:BLOB value="${page43FormBean.map.fld18_preload}"/>">preview</a>
		      </td>
		    </tr>
		  </table>
		</c:if>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld18"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								cover (thumbnail)
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:hidden property="fld12_preload"/>
			<html:file styleId="fld12" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld12" disabled="false" size="25"/>
		<c:if test="${not(empty page43FormBean.map.fld12_preload)}">
		  <table>
		    <tr>
		      <td>
		        <html:checkbox styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld12_clear" disabled="false"/> clear <a target="blank" href="<webratio:BLOB value="${page43FormBean.map.fld12_preload}"/>">preview</a>
		      </td>
		    </tr>
		  </table>
		</c:if>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld12"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								highlighted
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<div>
					<html:radio styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld13_locale" value="true" disabled="false"/>
					<bean:message key="boolean.yes"/>
					<html:radio styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld13_locale" value="false" disabled="false"/>
					<bean:message key="boolean.no"/>
				</div>
		<c:if test="false">
			<html:hidden property="fld13_locale"/>
		</c:if>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld13_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								list price * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld7_locale" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld7_locale" readonly="false"/><script type="text/javascript">
			WREventUtils.observe("fld7_locale", "change", function(event) { WREvent.observe(event, "page43", "ln25", $H({"isForm": true, "pressedLink": 'button:ln25', "selectiveRefresh": true, "sourcePage": 'page43', "indicator": 'fld7_locale_indicator'})); });
		</script>
		<span id="fld7_locale_indicator" style="display: none"><img src="WRResources/ajax/jquery-ui/themes/webratio/indicator.gif"></span>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld7_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								discount
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld19_locale" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld19_locale" readonly="false"/><script type="text/javascript">
			WREventUtils.observe("fld19_locale", "change", function(event) { WREvent.observe(event, "page43", "ln25", $H({"isForm": true, "pressedLink": 'button:ln25', "selectiveRefresh": true, "sourcePage": 'page43', "indicator": 'fld19_locale_indicator'})); });
		</script>
		<span id="fld19_locale_indicator" style="display: none"><img src="WRResources/ajax/jquery-ui/themes/webratio/indicator.gif"></span>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld19_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								saving
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld17_locale" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld17_locale" readonly="true"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld17_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								price
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld16_locale" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld16_locale" readonly="true"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld16_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								language * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld20" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld20" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld20"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								pages * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld21" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld21" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld21"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								published * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld22" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld22" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld22"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								authors list * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld23" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld23" readonly="false"/><script type="text/javascript">
				jQuery(function($) {
					$(document.getElementById("fld23")).wrAutocomplete({
						wrTokens: [","],
						minLength: 2,
						wrAction: "<webratio:Link link="ln65" escapeXml="false"/>,page43FormBean,button:ln65"
					});
						$("<span>").addClass("wr-indicator").insertAfter("#fld23");
				});
			</script>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld23"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								rating
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld25_locale" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld25_locale" readonly="true"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld25_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								category
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld24" styleClass="wr-submitButtons:ln23,ln65,ln57,ln59,ln25  field" property="fld24" readonly="true"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld24"/></span></td>
					 	</tr>
			<html:hidden property="fld30" styleId="fld30"/>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
			<c:if test="${webratio:isTargetAccessible('ln23', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln23', pageContext)}">
 			<input title="Edit Category" onclick="return ajaxRequest('page43FormBean', $H({isForm: true, pressedLink: 'button:ln23', selectiveRefresh: true, sourcePage: 'page43'})) " class=" button"  id="button:ln23" name="button:ln23" type="submit" value="Edit Category">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln57', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln57', pageContext)}">
			<input title="Cancel" onclick="$('#page43FormBean')[0].target='_self'" class=" button"  id="button:ln57" name="button:ln57" type="submit" value="Cancel">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln59', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln59', pageContext)}">
			<input title="Save" onclick="$('#page43FormBean')[0].target='_self'" class=" button"  id="button:ln59" name="button:ln59" type="submit" value="Save">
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
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>