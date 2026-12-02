<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page21"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page21.do${wrAjax ? '#!ajax=true' : ''}" styleId="page21FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page21">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page21"/>
				<input type="hidden" name="ln52" value="<webratio:Link link="ln52"/>">
					<input type="hidden" name="ln52_sr" value="<webratio:Link link="ln52" selectiveRefresh="true"/>">
				<input type="hidden" name="ln103" value="<webratio:Link link="ln103"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page21"/>]]>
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
		<c:if test="${webratio:isLayoutRefreshed('page21_grid_0', pageContext)}">
			<ControlData control="page21_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_6 alpha agrd_12">
					<div class="wr-ajaxDiv" id="page21_cell_0"></div>
				</div>
				<div class="grid_6 omega agrd_12">
					<div class="wr-ajaxDiv" id="page21_cell_6"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_6 alpha agrd_12">
					<div class="wr-ajaxDiv" id="page21_cell_12"></div>
				</div>
				<div class="grid_6 omega agrd_12">
					<div class="wr-ajaxDiv" id="page21_cell_18"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page21_cell_24"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page21_cell_36"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_0,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="mssu1_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mssu1_0,page21_cell_0,page21_grid_0', pageContext)}">
			<ControlData control="mssu1_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty mssu1) and (mssu1.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Notifications</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu1.data}">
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_6,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_6" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="gctu7_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('gctu7_0,page21_cell_6,page21_grid_0', pageContext)}">
			<ControlData control="gctu7_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped"><c:if test="${webratio:evaluateCondition('cexpr6', null, pageContext)}">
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
                 <td nowrap="nowrap">
                    <a title="My Cart" id="ln47" onclick="return ajaxRequest('<webratio:Link link="ln47" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln47', sourcePage: 'page21'}))" class=" link" href="<webratio:Link link="ln47" position="index"/>">							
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_12,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu6_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu6_0,page21_cell_12,page21_grid_0', pageContext)}">
			<ControlData control="pwu6_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty pwu6) and (pwu6.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Authors</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu6.scroller.of gt 3}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu6.scroller.current ne pwu6.scroller.first}">
							     	             <a title="<bean:message key="PowerIndex.First"/>" id="pwu6First" onclick="return ajaxRequest('<webratio:Link link="pwu6First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6First', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu6First" position="index"/>">							
					<bean:message key="PowerIndex.First"/></a>
								            </c:when>
								            <c:otherwise>
								           			<span><bean:message key="PowerIndex.First"/></span>
								           		</c:otherwise>
								        </c:choose>
								    </td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu6.scroller.current ne pwu6.scroller.previous}">
								    	         <a title="<bean:message key="PowerIndex.Previous"/>" id="pwu6Previous" onclick="return ajaxRequest('<webratio:Link link="pwu6Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6Previous', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu6Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu6.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu6.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu6.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu6.scroller.current ne pwu6.scroller.next}">
					    			    	     <a title="<bean:message key="PowerIndex.Next"/>" id="pwu6Next" onclick="return ajaxRequest('<webratio:Link link="pwu6Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6Next', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu6Next" position="index"/>">							
					<bean:message key="PowerIndex.Next"/></a>
					    		            </c:when>
						    	            <c:otherwise>
								           			<span><bean:message key="PowerIndex.Next"/></span>
						    	            </c:otherwise>
						    	        </c:choose>
								    </td>
								    <td class="scrollText">
								    	<c:choose>
					    		            <c:when test="${pwu6.scroller.current ne pwu6.scroller.last}">
						    		    	     <a title="<bean:message key="PowerIndex.Last"/>" id="pwu6Last" onclick="return ajaxRequest('<webratio:Link link="pwu6Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6Last', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu6Last" position="index"/>">							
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
									    <c:forEach var="current" varStatus="status" items="${pwu6.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu6.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu6Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu6Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6Block', sourcePage: 'page21'}))">${current}</a>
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
						             <a title="name" id="pwu6att24" onclick="return ajaxRequest('<webratio:Link link="pwu6att24" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu6att24', sourcePage: 'page21'}))" class=" sort" href="<webratio:Link link="pwu6att24" position="index"/>">							
					name</a>
					        </th>
<th class=" header"></th> 
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu6.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu6.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu6.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu6.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="View"/>
								</td>
								   <td class=" value<c:if test="${pwu6.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.name}"/>
								   </td>
									<td class=" value<c:if test="${pwu6.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu6.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <a title="View" id="ln38" onclick="return ajaxRequest('<webratio:Link link="ln38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln38', sourcePage: 'page21'}))" class=" linkCurrentAlternate" href="<webratio:Link link="ln38" position="index"/>">							
					View</a>
														</c:when>
														<c:otherwise>
															 <a title="View" id="ln38" onclick="return ajaxRequest('<webratio:Link link="ln38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln38', sourcePage: 'page21'}))" class=" linkCurrent" href="<webratio:Link link="ln38" position="index"/>">							
					View</a>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <a title="View" id="ln38" onclick="return ajaxRequest('<webratio:Link link="ln38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln38', sourcePage: 'page21'}))" class=" linkAlternate" href="<webratio:Link link="ln38" position="index"/>">							
					View</a>
														</c:when>
														<c:otherwise>
															 <a title="View" id="ln38" onclick="return ajaxRequest('<webratio:Link link="ln38" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln38', sourcePage: 'page21'}))" class=" link" href="<webratio:Link link="ln38" position="index"/>">							
					View</a>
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_18,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_18" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu12_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu12_0,page21_cell_18,page21_grid_0', pageContext)}">
			<ControlData control="enu12_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Rate</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu12Key" styleId="enu12Key"></html:hidden> 
		   		<table border="0" cellpadding="0" cellspacing="0">
		   			<tr>
		   				<td>
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu12" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								average
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld29_locale" styleClass="wr-submitButtons:ln52  field" property="fld29_locale" readonly="true"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld29_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								rating * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:select styleId="sfld4" styleClass="wr-submitButtons:ln52  selectionfield" property="sfld4" disabled="false">
			  		<html:option value=""><bean:message key="selectionfield.noselection"/></html:option>
			    <html:options property="sfld4List" labelProperty="sfld4LabelList"/>
			</html:select>
						</td>
								<td class="error"><span class=" error"><html:errors property="sfld4"/></span></td>
					 	</tr>
					</table>
						</td>
						<td valign="bottom">
					<table>
				      <tr>
					  <td> <input title="Rate" onclick="return ajaxRequest('page21FormBean', $H({isForm: true, pressedLink: 'button:ln52', selectiveRefresh: true, sourcePage: 'page21'})) " class=" button"  id="button:ln52" name="button:ln52" type="submit" value="Rate">
 </td>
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_24,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_24" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="dau3_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('dau3_0,page21_cell_24,page21_grid_0', pageContext)}">
			<ControlData control="dau3_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty dau3) and (dau3.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Details</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain DataUnit">
			    <table>
							<tr class="row">
			        		  	<th class=" header">cover</th>
			        		  	<td class=" value blob"><c:if test="${not (empty dau3.data.cover)}">
		<img border="0"  src="<webratio:BLOB value="${dau3.data.cover}"/>" alt="<c:out value="${dau3.data.cover.name}"/>" title="<c:out value="${dau3.data.cover.name}"/>"/> 
  </c:if></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">title</th>
			        		  	<td class=" value string"><c:out value="${dau3.data.title}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">authors list</th>
			        		  	<td class=" value string"><c:out value="${dau3.data.authorsList}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">list price</th>
			        		  	<td class=" value float"><fmt:formatNumber value="${dau3.data.listPrice}" pattern="${sbt1Pattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">discount</th>
			        		  	<td class=" value float"><fmt:formatNumber value="${dau3.data.discount}" pattern="${sbt1Pattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">price</th>
			        		  	<td class=" value float"><fmt:formatNumber value="${dau3.data.price}" pattern="${sbt1Pattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">description</th>
			        		  	<td class=" value text"><c:out value="${dau3.data.description}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">category</th>
			        		  	<td class=" value string"><c:out value="${dau3.data.category}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header"># comments</th>
			        		  	<td class=" value integer"><fmt:formatNumber value="${dau3.data.comments}" pattern="${integerPattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header"># rewiews</th>
			        		  	<td class=" value integer"><fmt:formatNumber value="${dau3.data.rewiews}" pattern="${integerPattern}"/></td>
			        		</tr>
							<tr class="row">
			        		  	<th class=" header">rating</th>
			        		  	<td class=" value integer"><fmt:formatNumber value="${dau3.data.rating}" pattern="${integerPattern}"/></td>
			        		</tr>
				  <tr>
				  <td colspan="22">
			           <table>
			               <tr>
			                 <td class="link"> <input title="Reviews" id="ln12" class=" link"  type="button" value="Reviews" onclick="return ajaxRequest('<webratio:Link link="ln12" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln12', sourcePage: 'page21'}))">
 </td>
<c:if test="${not(webratio:evaluateCondition('cexpr17', null, pageContext))}">
			                 <td class="link"> <c:if test="${not(webratio:evaluateCondition('cexpr17', 'index', pageContext))}"><input title="Comment" id="ln43" class=" link"  type="button" value="Comment" onclick="return ajaxRequest('<webratio:Link link="ln43" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln43', sourcePage: 'page21'}))"></c:if>
 </td>
</c:if>
<c:if test="${not(webratio:evaluateCondition('cexpr17', null, pageContext))}">
			                 <td class="link"> <c:if test="${not(webratio:evaluateCondition('cexpr17', 'index', pageContext))}"><input title="Buy" id="ln15" class=" link"  type="button" value="Buy" onclick="return ajaxRequest('<webratio:Link link="ln15" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln15', sourcePage: 'page21'}))"></c:if>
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
		<c:if test="${webratio:isLayoutRefreshed('page21_cell_36,page21_grid_0', pageContext)}">
			<ControlData control="page21_cell_36" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="pwu5_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('pwu5_0,page21_cell_36,page21_grid_0', pageContext)}">
			<ControlData control="pwu5_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty pwu5) and (pwu5.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Comments</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu5.scroller.of gt 10}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu5.scroller.current ne pwu5.scroller.first}">
							     	             <a title="<bean:message key="PowerIndex.First"/>" id="pwu5First" onclick="return ajaxRequest('<webratio:Link link="pwu5First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5First', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu5First" position="index"/>">							
					<bean:message key="PowerIndex.First"/></a>
								            </c:when>
								            <c:otherwise>
								           			<span><bean:message key="PowerIndex.First"/></span>
								           		</c:otherwise>
								        </c:choose>
								    </td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu5.scroller.current ne pwu5.scroller.previous}">
								    	         <a title="<bean:message key="PowerIndex.Previous"/>" id="pwu5Previous" onclick="return ajaxRequest('<webratio:Link link="pwu5Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5Previous', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu5Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu5.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu5.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu5.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu5.scroller.current ne pwu5.scroller.next}">
					    			    	     <a title="<bean:message key="PowerIndex.Next"/>" id="pwu5Next" onclick="return ajaxRequest('<webratio:Link link="pwu5Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5Next', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu5Next" position="index"/>">							
					<bean:message key="PowerIndex.Next"/></a>
					    		            </c:when>
						    	            <c:otherwise>
								           			<span><bean:message key="PowerIndex.Next"/></span>
						    	            </c:otherwise>
						    	        </c:choose>
								    </td>
								    <td class="scrollText">
								    	<c:choose>
					    		            <c:when test="${pwu5.scroller.current ne pwu5.scroller.last}">
						    		    	     <a title="<bean:message key="PowerIndex.Last"/>" id="pwu5Last" onclick="return ajaxRequest('<webratio:Link link="pwu5Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5Last', sourcePage: 'page21'}))" class=" scroll" href="<webratio:Link link="pwu5Last" position="index"/>">							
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
									    <c:forEach var="current" varStatus="status" items="${pwu5.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu5.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu5Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu5Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5Block', sourcePage: 'page21'}))">${current}</a>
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
						             <a title="added on" id="pwu5att50" onclick="return ajaxRequest('<webratio:Link link="pwu5att50" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu5att50', sourcePage: 'page21'}))" class=" sort" href="<webratio:Link link="pwu5att50" position="index"/>">							
					added on</a>
					        </th>
					        <th nowrap="nowrap" class=" header">
						            comment
					        </th>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu5.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu5.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu5.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu5.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt=""/>
								</td>
								   <td class=" value<c:if test="${pwu5.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> timestamp">				
										<fmt:formatDate value="${current.addedOn}" pattern="${timestampPattern}"/>
								   </td>
								   <td class=" value<c:if test="${pwu5.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> text">				
										<c:out value="${current.comment}"/>
								   </td>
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
					  <td> <input title="Login" onclick="$('#page21FormBean')[0].target='_self'" class=" button"  id="button:ln103" name="button:ln103" type="submit" value="Login">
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