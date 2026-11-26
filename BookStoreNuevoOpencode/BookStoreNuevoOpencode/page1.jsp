<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
	<%@ taglib prefix="html" uri="http://struts.apache.org/tags-html" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
	<%@ taglib prefix="bean" uri="http://struts.apache.org/tags-bean" %>
	<%@ taglib prefix="webratio" uri="http://www.webratio.com/2006/TagLib/JSP20" %>
	<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html; charset=UTF-8"%>
<webratio:Page page="page1"/>
<html>
  <head>
    <link href="Resources/favicon.png" rel="shortcut icon">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Content-type" content="text/html;charset=UTF-8">
    <title>Book Management</title>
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
	<script src="<webratio:Resource path="WRResources/ajax/webratio/widgets.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "wr-ui-widgets", "wr-resver": "7.2.18"}-->
	<link href="<webratio:Resource path="wr-css/units.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "WebRatio-units-style"}-->
	<link href="<webratio:Resource path="builtin/960_Fluid_Nestable_12.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-960gs-12"}-->
	<script src="<webratio:Resource path="wr-js/responsive-menu.js"/>" type="text/javascript"></script><!--[data] {"wr-resname": "WebRatio-responsive-menu-js"}-->
	<link href="<webratio:Resource path="WRResources/browsercontrol.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-browsercontrol-style"}-->
	<link href="<webratio:Resource path="wrdefault/css/default.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wrdefault-style"}-->
	<link href="<webratio:Resource path="builtin/grid_elements.css"/>" type="text/css" rel="stylesheet"><!--[data] {"wr-resname": "wr-ui-gridsystem"}-->
<script type="text/javascript">if (typeof wr !== "undefined") { wr.ui.html.resx.refreshLoaded(); }</script>
  </head>  
  <body>
	<c:if test="${wrBoxed}">
		<div <c:if test="${not wrAjax}">id="wr-${wrClientAppName}" data-wr-appid="${wrClientAppName}"</c:if> class="wr-appui wr-appui-${wrClientAppName}">
	</c:if>
	<webratio:CollectScripts var="inlineScripts" enabled="${wrBoxed}" eventHandlerWrapper="wr.keepScoped">
		<div id="_wr_page" title="BookStore;sv3#area3#page1"></div>
			<html:form action="form_page1.do${wrAjax ? '#!ajax=true' : ''}" styleId="page1FormBean" enctype="multipart/form-data">
		<c:if test="${wrBoxed}">
			<script>
				jQuery("#page1FormBean").prop("action", "${wrBaseURI}form_page1.do${wrAjax ? '#!ajax=true' : ''}");
			</script>
		</c:if>
		<div class="wr-ajaxDiv" id="page1HiddenFields">
			<html:hidden property="CSRFToken"/>
			<html:hidden property="lastURL" styleId="lastURL_page1"/>
				<input type="hidden" name="ln4" value="<webratio:Link link="ln4"/>">
				<input type="hidden" name="ln5" value="<webratio:Link link="ln5"/>">
				<input type="hidden" name="ln160" value="<webratio:Link link="ln160"/>">
					<input type="hidden" name="ln160_sr" value="<webratio:Link link="ln160" selectiveRefresh="true"/>">
				<input type="hidden" name="ln97" value="<webratio:Link link="ln97"/>">
				<input type="hidden" name="ln54" value="<webratio:Link link="ln54"/>">
		</div>
	    <div id="top">
	    	<div class="user">
	    		<div class="container">
	    			<div class="wr-ajaxDiv" id="mpage1_customlocation_0"><div class="wr-ajaxDiv" id="mpage1_grid_0">
<div class="wr-ajaxDiv" id="mpage1_cell_0">
	<div class="wr-ajaxDiv" id="dau2a_0">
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
</div>
</div>
</div></div>
	    		</div>
	    	</div>
	    	<div class="logo">
	    		<div class="container">
	    			<a href="page5.do" title="Home"><img src="wr-images/logo_big.png" width="264" height="66" alt="WebRatio"></a>
	    		</div>
	    	</div>
	    	<div class="main-menu">
	    		<div class="container">
	    			<a href="#navmenu" title="Menu" class="toggle-menu">Menu</a>
			    	<ul id="navmenu">
					        <li>
					           <c:if test="${webratio:isTargetAccessible('page5.link', pageContext)}">	
 <a class="" href="<webratio:Link link="page5.link"/>">
   Category Management
</a>
			</c:if>
					        </li>
					      	<li class="current">
					  		   <c:if test="${webratio:isTargetAccessible('page1.link', pageContext)}">	
 <a class="" href="<webratio:Link link="page1.link"/>">
   Book Search
</a>
			</c:if>
					         </li>
					        <li>
					           <c:if test="${webratio:isTargetAccessible('page42.link', pageContext)}">	
 <a class="" href="<webratio:Link link="page42.link"/>">
   Order Management
</a>
			</c:if>
					        </li>
					        <li>
					           <c:if test="${webratio:isTargetAccessible('page43.link', pageContext)}">	
 <a class="" href="<webratio:Link link="page43.link"/>">
   Book Management
</a>
			</c:if>
					        </li>
					</ul>
				</div>
	    	</div>
	    </div>
	    <div class="container">
			<div id="breadcrumb">
				<a href="page5.do" title="Home"><img src="wr-images/home_bc.png" width="12" height="11" alt="Home"></a>
				<span class="sep">&rsaquo;</span>
<c:if test="${webratio:isTargetAccessible('page1.link', pageContext)}">	
 <a class="" href="<webratio:Link link="page1.link"/>">
   Book Search
</a>
			</c:if>
  <span class="sep">&rsaquo;</span>
				<span>Book Management</span>
			</div>
			<div id="page-links">
			</div>
		</div>
		<div id="body" class="container">	
			<div id="grid" class=" has-right">
		    	<div class="wr-ajaxDiv" id="page1_grid_0">
<div class="container_12">
				<div class="grid_12 alpha omega agrd_24">
					<div class="wr-ajaxDiv" id="page1_cell_0">
	<div class="wr-ajaxDiv" id="mssu46_0">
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
</div>
</div>
				</div>
					<div class="clear"></div>
				<div class="grid_8 alpha container_8 agrd_16">
				<div class="grid_8 alpha omega agrd_16">
					<div class="wr-ajaxDiv" id="page1_cell_12">
	<div class="wr-ajaxDiv" id="enu1_0">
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
</div></div>
</div>
				</div>
					<div class="clear"></div>
				<div class="grid_8 alpha omega agrd_16">
					<div class="wr-ajaxDiv" id="page1_cell_24">
	<div class="wr-ajaxDiv" id="pwu3_0">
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
</div>
</div>
				</div>
					<div class="clear"></div>
				</div>
				<div class="grid_4 omega agrd_8">
					<div class="wr-ajaxDiv" id="page1_cell_20">
	<div class="wr-ajaxDiv" id="enu16_0"><c:if test="${webratio:evaluateCondition('cexpr14', null, pageContext)}">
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
</div></c:if></div>
</div>
				</div>
					<div class="clear"></div>
</div>
</div>
	    	</div>
			<div id="right-column">
			</div>
	  	</div>
		<div id="copyright">
			<div class="container">
				<div style="color: #666; font-family: Tahoma; font-size: small; text-decoration: none;">
					<span>|</span>
					<span>generated by</span>
					<a target="_blank" title="WebRatio | High Productivity Web and Mobile App Dev Platform" href="http://www.webratio.com" style="color: #666;font-family: Tahoma;font-size: small;text-decoration: none;"><span style="color: #036; padding: 0px; margin: 0px;">Web</span><img style="width: 8px; height: 8px; border: 0px; padding: 0px; margin: 0px;" alt="Generated by WebRatio" src="WRResources/WRLogo8.png" ><span style="color: #C00; padding: 0px; margin: 0px;">Ratio</span></a><sup style="font-size: 80%;">&reg;</sup>
					<span>|</span>
				</div>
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
		<webratio:LinkInfos page="page1"/>
	</script>
		<script type="application/json" class="wr-linkInfosSelective">
			<webratio:LinkInfos page="page1" selectiveRefresh="true"/>
		</script>
	<script type="application/json" class="wr-linkData">
		<webratio:LinkData page="page1"/>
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