<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
	<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html; charset=UTF-8"%> 
<webratio:Page page="page69"/>
<html>
<head>
  <title>Editorial Reviews</title>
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
		<div id="_wr_page" title="BookStore;mov2#mpkg11#hym52#page69"></div>
			<html:form action="form_page69_miu14.do${wrAjax ? '#!ajax=true' : ''}" styleId="page69_miu14FormBean" enctype="multipart/form-data">
		<c:if test="${wrBoxed}">
			<script>
				jQuery("#page69_miu14FormBean").prop("action", "${wrBaseURI}form_page69_miu14.do${wrAjax ? '#!ajax=true' : ''}");
			</script>
		</c:if>
		<div class="wr-ajaxDiv" id="page69_miu14HiddenFields">
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page69_miu14"/>
		</div>
<div class="wr-ajaxDiv" id="page69_grid_0">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page69_cell_0">
	<div class="wr-ajaxDiv" id="pwu16_0">
<c:choose>
<c:when test="${not(empty pwu16) and (pwu16.dataSize gt 0)}">
	<div class="frame">
	<div class="frame-title">Editorial Reviews</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
					<c:if test="${pwu16.scroller.of gt 5}">
						<table border="0" cellspacing="1" cellpadding="2">
						   <tr> 
									<td class="scrollText">
								        <c:choose>
								            <c:when test="${pwu16.scroller.current ne pwu16.scroller.first}">
							     	             <c:if test="${webratio:isTargetAccessible('pwu16First', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.First"/>" id="pwu16First" onclick="return ajaxRequest('<webratio:Link link="pwu16First" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16First', sourcePage: 'page69_miu14'}))" class=" scroll" href="<webratio:Link link="pwu16First" position="index"/>">							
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
							                <c:when test="${pwu16.scroller.current ne pwu16.scroller.previous}">
								    	         <c:if test="${webratio:isTargetAccessible('pwu16Previous', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Previous"/>" id="pwu16Previous" onclick="return ajaxRequest('<webratio:Link link="pwu16Previous" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16Previous', sourcePage: 'page69_miu14'}))" class=" scroll" href="<webratio:Link link="pwu16Previous" position="index"/>">							
					<bean:message key="PowerIndex.Previous"/></a>
	</c:if>
							                </c:when>
							                <c:otherwise>
								           			<span><bean:message key="PowerIndex.Previous"/></span>
								           	</c:otherwise>
							            </c:choose>
								    </td>
							    <td class="scrollText" nowrap>${pwu16.scroller.from} <bean:message key="PowerIndex.To"/> ${pwu16.scroller.to} <bean:message key="PowerIndex.Of"/> ${pwu16.scroller.of}</td>
								    <td class="scrollText">
								        <c:choose>
							                <c:when test="${pwu16.scroller.current ne pwu16.scroller.next}">
					    			    	     <c:if test="${webratio:isTargetAccessible('pwu16Next', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Next"/>" id="pwu16Next" onclick="return ajaxRequest('<webratio:Link link="pwu16Next" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16Next', sourcePage: 'page69_miu14'}))" class=" scroll" href="<webratio:Link link="pwu16Next" position="index"/>">							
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
					    		            <c:when test="${pwu16.scroller.current ne pwu16.scroller.last}">
						    		    	     <c:if test="${webratio:isTargetAccessible('pwu16Last', pageContext)}">
		 			<a title="<bean:message key="PowerIndex.Last"/>" id="pwu16Last" onclick="return ajaxRequest('<webratio:Link link="pwu16Last" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16Last', sourcePage: 'page69_miu14'}))" class=" scroll" href="<webratio:Link link="pwu16Last" position="index"/>">							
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
									    <c:forEach var="current" varStatus="status" items="${pwu16.scroller.blocks}">
									      <c:set var="index" value="${status.index}"/>
									      <span class="jump">
									      <c:choose>
									        <c:when test="${current ne pwu16.scroller.current}">
									          <a class=" link" href="<webratio:Link escapeXml="true" link="pwu16Block" position="index"/>"  onclick="return ajaxRequest('<webratio:Link link="pwu16Block" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16Block', sourcePage: 'page69_miu14'}))">${current}</a>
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
						             <c:if test="${webratio:isTargetAccessible('pwu16att49', pageContext)}">
		 			<a title="added on" id="pwu16att49" onclick="return ajaxRequest('<webratio:Link link="pwu16att49" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'pwu16att49', sourcePage: 'page69_miu14'}))" class=" sort" href="<webratio:Link link="pwu16att49" position="index"/>">							
					added on</a>
	</c:if>
					        </th>
					        <th nowrap="nowrap" class=" header">
						            reviewer
					        </th>
					        <th nowrap="nowrap" class=" header">
						            review
					        </th>
			<c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
<c:if test="${webratio:evaluateCondition('cexpr21', null, pageContext)}">
<th class=" header"></th> 
</c:if>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
<c:if test="${webratio:evaluateCondition('cexpr21', null, pageContext)}">
<th class=" header"></th> 
</c:if>
			</c:if>
						</tr>
						<!-- end header -->
				<!-- instances -->
				<c:forEach var="current" varStatus="status" items="${pwu16.data}">
					<c:set var="index" value="${status.index}"/>	
						<tr class="row<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">	
								<td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
									<img src="WRResources/spacer.gif" class="bullet<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>" border="0" alt="Edit"/>
								</td>
								   <td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> timestamp">				
										<fmt:formatDate value="${current.addedOn}" pattern="${timestampPattern}"/>
								   </td>
								   <td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> string">				
										<c:out value="${current.reviewer}"/>
								   </td>
								   <td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if> text">				
										<c:out value="${current.review}"/>
								   </td>
			<c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
<c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}">
									<td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu16.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
		 			<a title="Edit" id="ln260" onclick="return ajaxRequest('<webratio:Link link="ln260" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln260', sourcePage: 'page69_miu14'}))" class=" linkCurrentAlternate" href="<webratio:Link link="ln260" position="index"/>">							
					Edit</a>
	</c:if></c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
		 			<a title="Edit" id="ln260" onclick="return ajaxRequest('<webratio:Link link="ln260" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln260', sourcePage: 'page69_miu14'}))" class=" linkCurrent" href="<webratio:Link link="ln260" position="index"/>">							
					Edit</a>
	</c:if></c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
		 			<a title="Edit" id="ln260" onclick="return ajaxRequest('<webratio:Link link="ln260" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln260', sourcePage: 'page69_miu14'}))" class=" linkAlternate" href="<webratio:Link link="ln260" position="index"/>">							
					Edit</a>
	</c:if></c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:if test="${webratio:isTargetAccessible('ln260', pageContext)}">
		 			<a title="Edit" id="ln260" onclick="return ajaxRequest('<webratio:Link link="ln260" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln260', sourcePage: 'page69_miu14'}))" class=" link" href="<webratio:Link link="ln260" position="index"/>">							
					Edit</a>
	</c:if></c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
</c:if>
			</c:if>
			<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
<c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}">
									<td class=" value<c:if test="${pwu16.currentIndex eq index}">Current</c:if><c:if test="${index mod 2 eq 0}">Alternate</c:if>">
										<c:choose>
							   				<c:when test="${pwu16.currentIndex eq index}">
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
		 			<a title="Delete" id="ln261" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln261" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln261', sourcePage: 'page69_miu14'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkCurrentAlternate" href="<webratio:Link link="ln261" position="index"/>">							
					Delete</a>
	</c:if></c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
		 			<a title="Delete" id="ln261" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln261" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln261', sourcePage: 'page69_miu14'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkCurrent" href="<webratio:Link link="ln261" position="index"/>">							
					Delete</a>
	</c:if></c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:when>
							   				<c:otherwise>
							   						<c:choose>
							   							<c:when test="${index mod 2 eq 0}">
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
		 			<a title="Delete" id="ln261" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln261" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln261', sourcePage: 'page69_miu14'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" linkAlternate" href="<webratio:Link link="ln261" position="index"/>">							
					Delete</a>
	</c:if></c:if>
														</c:when>
														<c:otherwise>
															 <c:if test="${webratio:evaluateCondition('cexpr21', 'index', pageContext)}"><c:set var="_wr_message"><bean:message key="areyousure"/></c:set>
	<% pageContext.setAttribute("_wr_message", org.apache.commons.lang.StringEscapeUtils.escapeJavaScript((String) pageContext.getAttribute("_wr_message")));%>
		<c:if test="${webratio:isTargetAccessible('ln261', pageContext)}">
		 			<a title="Delete" id="ln261" onclick=" var c = confirm('<c:out value="${_wr_message}"/>'); if (c) { return ajaxRequest('<webratio:Link link="ln261" position="index" selectiveRefresh="true"/>', $H({pressedLink: 'ln261', sourcePage: 'page69_miu14'})) } else { event.preventDefault ? event.preventDefault() : event.returnValue = false; } return c; " class=" link" href="<webratio:Link link="ln261" position="index"/>">							
					Delete</a>
	</c:if></c:if>
														</c:otherwise>
							   						</c:choose>
							   				</c:otherwise>
							   			</c:choose>
						   			</td>
</c:if>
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
	<div class="frame-title">Editorial Reviews</div>
	<div class="frame-content">
		<div class="plain ">
			<div class="plain PowerIndexUnit">
				<table>
				    <tr>
				      <td><bean:message key="noreviews"/></td>
				    </tr>
				</table>
			</div>
		</div>
	</div>
</div>
</c:otherwise>
</c:choose>
</div>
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
		<webratio:LinkInfos page="page69"/>
	</script>
		<script type="application/json" class="wr-linkInfosSelective">
			<webratio:LinkInfos page="page69" selectiveRefresh="true"/>
		</script>
	<script type="application/json" class="wr-linkData">
		<webratio:LinkData page="page69"/>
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