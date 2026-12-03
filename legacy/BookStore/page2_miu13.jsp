<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
	<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html; charset=UTF-8"%> 
<webratio:Page page="page2"/>
<html>
<head>
  <title>Cart</title>
  <meta http-equiv="content-type" content="text/html; charset=utf-8" />
  <c:set var="wrAjaxDebugLevel" value="minimal"/>
	<link href="<webratio:Resource path="WRResources/ajax/jquery-ui/themes/smoothness/jquery-ui.min.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "jquery-ui-style", "wr-resver": "1.9.2"}-->
	<script src="<webratio:Resource path="WRResources/ajax/jquery/jquery.min.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "jquery", "wr-resver": "1.12.4"}-->
	<script src="<webratio:Resource path="WRResources/script.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "wr-utils-supportscripts", "wr-resver": "7.2.18"}-->
	<script src="<webratio:Resource path="WRResources/ajax/jquery-ui/jquery-ui.min.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "jquery-ui", "wr-resver": "1.9.2"}-->
	<link href="<webratio:Resource path="WRResources/ajax/jquery-ui/themes/webratio/style.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-ui-style", "wr-resver": "7.2.18"}-->
			<c:if test="${not(empty webratio:expandLayoutResourceContent('BUILTIN/wr-runtime', 'WRResources/ajax/webratio/', pageContext))}">
	<script src="<webratio:Resource path="${webratio:expandLayoutResourceContent('BUILTIN/wr-runtime', 'WRResources/ajax/webratio/', pageContext)}"/>" type="text/javascript"></script><!--[data] {"wr-resname": "wr-runtime", "wr-resver": "7.2.18"}-->
<c:if test="${not wrAjax and not webratio:isWindow(pageContext)}">
	<script type="text/javascript">
		<c:choose>
			<c:when test="${wrBoxed}">
				(wr._configs = (wr._configs || {}))["${wrClientAppName}"] = (function() {
					var app = new wr.app.App("${wrClientAppName}");
					app.configure({
			</c:when>
			<c:otherwise>
				(function() { 
					wr.getApp().mergeConfig({
			</c:otherwise>
		</c:choose>
			log: {
				implementation: "wr.log.LogPlugin",
				appenders: [
					"wr.log.HtmlAppender"
				],
				categories: {
					<c:choose>
						<c:when test="${wrAjaxDebugLevel eq 'full'}">
							"": wr.log.Level.DEBUG
						</c:when>
						<c:otherwise>
							"": wr.log.Level.WARN,
							"wr.logic.AjaxRequestActor._response": wr.log.Level.DEBUG,
							"wr.ui.html.ElementViewer._code": wr.log.Level.DEBUG,
							"wr.widgets": wr.log.Level.DEBUG
						</c:otherwise>
					</c:choose>
				}
			},
		ui: {
			implementation: "wr.ui.UIPlugin",
			factories: {
				"display": "wr.ui.DisplayControlFactory",
				"window": "wr.ui.WindowControlFactory",
				"default": "wr.ui.ViewerBasedControlFactory"
			},
			display: { 
				factory: "display", 
				viewer: "wr.ui.web.BrowserViewer",
				views: {
					"${wrCurrentWindowName}": {
						factory: "window",
						viewer: "${wrBoxed ? 'wr.ui.web.BoxViewer' : 'wr.ui.web.WindowViewer'}",
						viewerConfig: { <c:if test="${wrBoxed}">boxSelector: "#wr-${wrClientAppName}"</c:if> },
						views: {
							"${wrCurrentWindowName}_page": {
								viewer: "wr.ui.html.ContainerElementViewer",
								viewerConfig: { containersFilter: ".wr-ajaxDiv" }
							}
						}
					}
				}
			}
		},
		nav: {
			implementation: "wr.nav.NavPlugin",
			routers: [ {
				name: "wr.nav.PropagationRouter",
				priority: -50
			}, {
				name: "wr.nav.HttpWebRouter",
				priority: -100
			} ]
		},
		logic: {
			implementation: "wr.logic.LogicPlugin"
		},
		oldajax: {
			implementation: "wr.LegacyAjaxPlugin",
				containersFilter: ".wr-ajaxDiv"
			}
		<c:choose>
			<c:when test="${wrBoxed}">
					}).chain(function() {
						app.init();
					}).chain(function() {
						app.start();
					});
				});
			</c:when>
			<c:otherwise>
					});
				})();
			</c:otherwise>
		</c:choose>
	</script>
</c:if>
			</c:if>
	<link href="<webratio:Resource path="wr-css/global.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "WebRatio-global-style"}-->
	<link href="<webratio:Resource path="wr-css/menu.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "WebRatio-menu-style"}-->
			<!--[if lt IE 9]>
	<script src="<webratio:Resource path="wr-js/respond.min.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "WebRatio-respond-js"}-->
			<![endif]-->
	<link href="<webratio:Resource path="wr-css/units.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "WebRatio-units-style"}-->
	<link href="<webratio:Resource path="builtin/960_Fluid_Nestable_12.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-960gs-12"}-->
	<script src="<webratio:Resource path="wr-js/responsive-menu.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "WebRatio-responsive-menu-js"}-->
	<link href="<webratio:Resource path="WRResources/browsercontrol.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-browsercontrol-style"}-->
	<link href="<webratio:Resource path="wrdefault/css/default.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wrdefault-style"}-->
	<link href="<webratio:Resource path="builtin/grid_elements.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-ui-gridsystem"}-->
<script type="text/javascript">if (typeof wr !== "undefined") { wr.ui.html.resx.refreshLoaded(); }</script>
</head>
<body style="background-color:white">
	<c:if test="${wrBoxed}">
		<div <c:if test="${not wrAjax}">id="wr-${wrClientAppName}" data-wr-appid="${wrClientAppName}"</c:if> class="wr-appui wr-appui-${wrClientAppName}">
	</c:if>
	<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
		<div id="_wr_page" title="BookStore;mov2#mpkg13#hym1#page2"></div>
			<html:form action="form_page2_miu13.do${wrAjax ? '#!ajax=true' : ''}" styleId="page2_miu13FormBean" enctype="multipart/form-data">
		<c:if test="${wrBoxed}">
			<script>
				jQuery("#page2_miu13FormBean").prop("action", "${wrBaseURI}form_page2_miu13.do${wrAjax ? '#!ajax=true' : ''}");
			</script>
		</c:if>
		<div class="wr-ajaxDiv" id="page2_miu13HiddenFields">
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page2_miu13"/>
		</div>
<div class="wr-ajaxDiv" id="page2_grid_0">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_0">
	<div class="wr-ajaxDiv" id="mssu4_0"><c:if test="${webratio:evaluateCondition('cexpr11', null, pageContext)}">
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
</c:if></div>
</div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_12">
	<div class="wr-ajaxDiv" id="dau5_0"><c:if test="${webratio:evaluateCondition('cexpr11', null, pageContext)}">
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
    </c:if></div>
</div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_24">
	<div class="wr-ajaxDiv" id="dau6_0"><c:if test="${not(webratio:evaluateCondition('cexpr11', null, pageContext))}">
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
    </c:if></div>
</div>
				</div>
					<div class="clear"></div>
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page2_cell_36">
	<div class="wr-ajaxDiv" id="pwu10_0"><c:if test="${not(webratio:evaluateCondition('cexpr11', null, pageContext))}">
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
</c:if></div>
</div>
				</div>
					<div class="clear"></div>
</div>
</div>
		</html:form>
		<script type="text/javascript">
			if (typeof wr !== "undefined" && wr.getApp().isConfigurable()) {
				wr.getApp().mergeConfig({
					"ui+": {
						autoFocusFirstWindow: true
					}
				});
			}
		</script>
	<script type="application/json" class="wr-linkInfos">
		<webratio:LinkInfos page="page2"/>
	</script>
		<script type="application/json" class="wr-linkInfosSelective">
			<webratio:LinkInfos page="page2" selectiveRefresh="true"/>
		</script>
	<script type="application/json" class="wr-linkData">
		<webratio:LinkData page="page2"/>
	</script>
</webratio:CollectScripts>
<c:if test="${wrBoxed}">
		</div>
		<c:if test="${not wrAjax}">
			<script type="text/javascript">
				jQuery(function($) {
					wr.ui.html.addRemoveListener($("#wr-${wrClientAppName}")[0], $.proxy(wr.runScoped, this, "${wrClientAppName}", wr.LegacyAjaxPlugin.exit));
				});
				wr._configs["${wrClientAppName}"]();
			</script>
		</c:if>
		<c:if test="${not(empty inlineScripts)}">
			<script type="text/javascript">
				wr.runScoped("${wrClientAppName}", function(ajaxRequest, WRAjaxRequest, $H, WRAjax, WRAjaxRequestUtils, WRAjaxRequestQueue, WREvent, WREventUtils, Form) {
					${inlineScripts}
				});
			</script>
		</c:if>
</c:if>
</body>
</html>