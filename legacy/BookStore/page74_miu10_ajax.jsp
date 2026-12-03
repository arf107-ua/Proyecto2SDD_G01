<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page74"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page74_miu10.do${wrAjax ? '#!ajax=true' : ''}" styleId="page74_miu10FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page74_miu10">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page74_miu10"/>
				<input type="hidden" name="ln124" value="<webratio:Link link="ln124"/>">
					<input type="hidden" name="ln124_sr" value="<webratio:Link link="ln124" selectiveRefresh="true"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page74"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('page74_grid_0', pageContext)}">
			<ControlData control="page74_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page74_cell_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page74_cell_0,page74_grid_0', pageContext)}">
			<ControlData control="page74_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="page74_grid_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page74_grid_1,page74_cell_0,page74_grid_0', pageContext)}">
			<ControlData control="page74_grid_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="wr-ajaxDiv" id="page74_cell_1"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page74_cell_1,page74_grid_1,page74_cell_0,page74_grid_0', pageContext)}">
			<ControlData control="page74_cell_1" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu21_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu21_0,page74_cell_1,page74_grid_1,page74_cell_0,page74_grid_0', pageContext)}">
			<ControlData control="enu21_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Comment Information</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu21Key" styleId="enu21Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="2" class="error">
							<html:errors property="enu21" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								comment
							</th>
						   </tr><tr class="row">		
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:textarea styleId="fld64" styleClass=" field" style="box-sizing:border-box; width:352px; height:271px" property="fld64" readonly="false"/>		
				<script type="text/javascript">
					if (CKEDITOR.instances['fld64']) {
						CKEDITOR.instances['fld64'].destroy(true);
					}
					CKEDITOR.replace('fld64', {
						width    : 350,
						height   : 200,
						toolbar  : 'WebRatioDefault',
						language : '<%= ((java.util.Locale) session.getAttribute(org.apache.struts.Globals.LOCALE_KEY)).getLanguage() %>',
						baseHref : '<%= wrBaseURI %>',
						readOnly : false
					});
				</script>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld64"/></span></td>
					 	</tr>
			<html:hidden property="fld28" styleId="fld28"/>
					<tr>
						<td colspan="2">
					<table>
				      <tr>
					  <td> <input title="Save" onclick="return ajaxRequest('page74_miu10FormBean', $H({isForm: true, pressedLink: 'button:ln124', selectiveRefresh: true, sourcePage: 'page74_miu10'})) " class=" button"  id="button:ln124" name="button:ln124" type="submit" value="Save">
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
		<![CDATA[
		</html:form>
	]]>
</PageRefresh>