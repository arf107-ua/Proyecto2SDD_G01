<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page70"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page70_miu9.do${wrAjax ? '#!ajax=true' : ''}" styleId="page70_miu9FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page70_miu9">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page70_miu9"/>
				<input type="hidden" name="ln125" value="<webratio:Link link="ln125"/>">
				<input type="hidden" name="ln126" value="<webratio:Link link="ln126"/>">
					<input type="hidden" name="ln126_sr" value="<webratio:Link link="ln126" selectiveRefresh="true"/>">
				<input type="hidden" name="ln103" value="<webratio:Link link="ln103"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page70"/>]]>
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
		<c:if test="${webratio:isLayoutRefreshed('page70_grid_0', pageContext)}">
			<ControlData control="page70_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page70_cell_0"></div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page70_cell_12"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page70_cell_0,page70_grid_0', pageContext)}">
			<ControlData control="page70_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="mssu5_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('mssu5_0,page70_cell_0,page70_grid_0', pageContext)}">
			<ControlData control="mssu5_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<c:if test="${not(empty mssu5) and (mssu5.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Notifications</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain MultiMessageUnit">
				<table>
					<tr>
					<c:forEach var="current" varStatus="status" items="${mssu5.data}">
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
		<c:if test="${webratio:isLayoutRefreshed('page70_cell_12,page70_grid_0', pageContext)}">
			<ControlData control="page70_cell_12" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu20_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu20_0,page70_cell_12,page70_grid_0', pageContext)}">
			<ControlData control="enu20_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">User Information</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu20Key" styleId="enu20Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu20" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								first name * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld47" styleClass="wr-submitButtons:ln126  field" property="fld47" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld47"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								last name * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld48" styleClass="wr-submitButtons:ln126  field" property="fld48" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld48"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								birth date * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<div>
				<div style="padding-right: 24px; white-space: nowrap">
					<html:text  size="25" styleId="fld60_locale" styleClass="wr-submitButtons:ln126  field" property="fld60_locale" readonly="false" style="width: 100%; margin: 0"/>
					<c:choose><c:when test="false">
						<img src="Resources/calendar_disabled.gif" />
					</c:when><c:otherwise>
						<script type="text/javascript">
							jQuery(function($) { 								
								var pattern = $.wr.calendar.dateConfigFromJava("${datePattern}");
								$('#fld60_locale').datepicker({
									showOn: "button",
									showWeek: true,
									buttonImage: "Resources/calendar.gif",
									buttonImageOnly: true,
									showButtonPanel: true,
									dateFormat: pattern.dateFormat,
									firstDay: <%= java.util.Calendar.getInstance((java.util.Locale) session.getAttribute(org.apache.struts.Globals.LOCALE_KEY)).getFirstDayOfWeek() - 1 %>
								});
							});
						</script>
					</c:otherwise></c:choose>
				</div>
			</div>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld60_locale"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								gender * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:select styleId="sfld13" styleClass="wr-submitButtons:ln126  selectionfield" property="sfld13" disabled="false">
			  		<html:option value=""><bean:message key="selectionfield.noselection"/></html:option>
			    <html:options property="sfld13List" labelProperty="sfld13LabelList"/>
			</html:select>
						</td>
								<td class="error"><span class=" error"><html:errors property="sfld13"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								email * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld46" styleClass="wr-submitButtons:ln126  field" property="fld46" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld46"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								username * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld44" styleClass="wr-submitButtons:ln126  field" property="fld44" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld44"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								password * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<input type="password" autocomplete="off" id="fld45" size="25" class="wr-submitButtons:ln126  field" name="fld45" 
		/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld45"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								confirm password * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<input type="password" autocomplete="off" id="fld62" size="25" class="wr-submitButtons:ln126  field" name="fld62" 
		/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld62"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								shipping address * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld61" styleClass="wr-submitButtons:ln126  field" property="fld61" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld61"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								terms and conditions * 
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<table>
			<c:forEach var="current" varStatus="status" items="${page70_miu9FormBean.map.msfld1List}">
				<tr>
					<td class=" multiselectionfield">
						<html:multibox styleClass="wr-submitButtons:ln126  multiselectionfield" property="msfld1" value="${current}" disabled="false" styleId="msfld1_${status.index}"/>
						   <c:out value="${page70_miu9FormBean.map.msfld1LabelList[status.index]}"/>
					</td>
				</tr>
			</c:forEach>
		</table>
						</td>
								<td class="error"><span class=" error"><html:errors property="msfld1"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								captcha
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<table>
	      <tr>
	        <c:set var="captchaImageUrl">captcha.fld63.jpg?t=<%=System.currentTimeMillis()%></c:set>
	        <td style="border:1px solid black" align="center"><img id="captcha_fld63" src="<webratio:BLOB value="${captchaImageUrl}"/>"/></td>
	        <td style="border:1px solid black" align="left" onClick="$('#captcha_fld63').attr('src', '<webratio:BLOB value="${captchaImageUrl}"/>&amp;renew=' + new Date().valueOf())"><img src="Resources/refresh.png"/></td>
	      </tr>
	      <tr>  
	        <td><html:text  size="25" styleId="fld63" styleClass="wr-submitButtons:ln126  field" property="fld63" readonly="false"/></td>
	      </tr>
	    </table>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld63"/></span></td>
					 	</tr>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
					  <td> <input title="Confirm" onclick="return ajaxRequest('page70_miu9FormBean', $H({isForm: true, pressedLink: 'button:ln126', selectiveRefresh: true, sourcePage: 'page70_miu9'})) " class=" button"  id="button:ln126" name="button:ln126" type="submit" value="Confirm">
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
					  <td> <input title="Login" onclick="$('#page70_miu9FormBean')[0].target='_self'" class=" button"  id="button:ln103" name="button:ln103" type="submit" value="Login">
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