<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/xml; charset=UTF-8"%>
<webratio:Page page="page68"/>
<PageRefresh>
		<![CDATA[
			<html:form action="form_page68_miu14.do${wrAjax ? '#!ajax=true' : ''}" styleId="page68_miu14FormBean" enctype="multipart/form-data">
		]]>
		<HiddenFields page="page68_miu14">
			<![CDATA[
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page68_miu14"/>
				<input type="hidden" name="ln99" value="<webratio:Link link="ln99"/>">
				<input type="hidden" name="ln114" value="<webratio:Link link="ln114"/>">
					<input type="hidden" name="ln114_sr" value="<webratio:Link link="ln114" selectiveRefresh="true"/>">
				<input type="hidden" name="ln115" value="<webratio:Link link="ln115"/>">
		]]>
		</HiddenFields>
		<LinkData>
			<![CDATA[<webratio:LinkData page="page68"/>]]>
		</LinkData>
		<c:if test="${webratio:isLayoutRefreshed('page68_grid_0', pageContext)}">
			<ControlData control="page68_grid_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page68_cell_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('page68_cell_0,page68_grid_0', pageContext)}">
			<ControlData control="page68_cell_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
	<div class="wr-ajaxDiv" id="enu19_0"></div>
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
		<c:if test="${webratio:isLayoutRefreshed('enu19_0,page68_cell_0,page68_grid_0', pageContext)}">
			<ControlData control="enu19_0" type="text/html">
				<![CDATA[<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
<div class="frame">
	<div class="frame-title">Editorial Review Information</div>
	<div class="frame-content">
	 <div class="plain ">
		<div class="plain EntryUnit">
		    <html:hidden property="enu19Key" styleId="enu19Key"></html:hidden> 
				<table>
					<tr>
						<td colspan="3" class="error">
							<html:errors property="enu19" />
						</td>
					</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								reviewer
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:text  size="25" styleId="fld41" styleClass="wr-submitButtons:ln114,ln99  field" property="fld41" readonly="false"/>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld41"/></span></td>
					 	</tr>
					<tr class="row">
							<th valign="middle" class=" header">
								review
							</th>
						<td valign="middle" nowrap="nowrap" class=" value">
								<html:textarea styleId="fld42" styleClass=" field" style="box-sizing:border-box; width:352px; height:271px" property="fld42" readonly="false"/>		
				<script type="text/javascript">
					if (CKEDITOR.instances['fld42']) {
						CKEDITOR.instances['fld42'].destroy(true);
					}
					CKEDITOR.replace('fld42', {
						width    : 350,
						height   : 200,
						toolbar  : 'WebRatioDefault',
						language : '<%= ((java.util.Locale) session.getAttribute(org.apache.struts.Globals.LOCALE_KEY)).getLanguage() %>',
						baseHref : '<%= wrBaseURI %>',
						readOnly : false
					});
				</script>
						</td>
								<td class="error"><span class=" error"><html:errors property="fld42"/></span></td>
					 	</tr>
			<html:hidden property="fld43" styleId="fld43"/>
					<tr>
						<td colspan="3">
					<table>
				      <tr>
			<c:if test="${webratio:isTargetAccessible('ln114', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln114', pageContext)}">
 			<input title="Save" onclick="return ajaxRequest('page68_miu14FormBean', $H({isForm: true, pressedLink: 'button:ln114', selectiveRefresh: true, sourcePage: 'page68_miu14'})) " class=" button"  id="button:ln114" name="button:ln114" type="submit" value="Save">
	</c:if>
 </td>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln99', pageContext)}">
					  <td> <c:if test="${webratio:isTargetAccessible('ln99', pageContext)}">
 			<input title="Cancel" onclick="return ajaxRequest('page68_miu14FormBean', $H({isForm: true, pressedLink: 'button:ln99', selectiveRefresh: false, sourcePage: 'page68_miu14'})) " class=" button"  id="button:ln99" name="button:ln99" type="submit" value="Cancel">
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