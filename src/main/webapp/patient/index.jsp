<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>

<head>
  <meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
  <meta name="renderer" content="webkit" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>河南大学第一附属医院</title>
  <meta name="Keywords" content="医院标题,人民医院,省医,山西人民医院,咨询, 留言, 山西医院, 寻医问药" />
  <meta name="Description"
        content="医院标题位于山西省太原市，建院于1906年，是一家三级甲等综合医院。医院秉承“患者至上，员工为本”的服务理念，弘扬“仁爱、博学、严谨、卓越”的医院精神，坚持“人民医院为人民”的办院宗旨，造就了一支业务精湛、医德高尚、纪律严明、作风过硬的职工队伍，树立了社会满意、患者信赖的良好形象。先后获得全国精神文明建设先进单位、全国文明单位、全国卫生系统先进集体、全国医院文化建设先进单位等多项荣誉称号。" />
  <meta name="robots" content="All" />
  <meta http-equiv="mobile-agent" content="format=html5;url=http://m.hnsrmyy.net/" />
  <noscript>
    <meta http-equiv="refresh" content="0; url=/noscript.htm" />
  </noscript>
  <!--[if lt IE 7]><meta http-equiv="refresh" content="0; url=/YouLose.htm" /><![endif]-->
  <meta name="Author" content="miraclevision technical team,kunyi" />

  <link rel="icon" href="favicon.ico" type="image/x-icon" />
  <link rel="shortcut icon" href="favicon.ico" type="image/x-icon" />
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/normalize.css" type="text/css" />
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/index.css" type="text/css" />
  <!--[if lt IE 9]><script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/Kunyi.Respond.min.js" ></script><![endif]-->
  <script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/KunyiHTML5.min.js"></script>
  <script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/Kunyilibrary.js"></script>
</head>

<body>
<script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/Kunyi.Init.js"></script>


<div style="position: fixed;top:90px;left: 5px;z-index: 5;">
  <img src="<%=request.getContextPath()%>/<%= request.getSession().getAttribute("avatar") %>" style="vertical-align: center; width:60px;height:60px;border-radius: 30px;"/>
</div>

<h1 style="position: fixed;top: 105px;left: 70px;z-index: 5;">
  <%= request.getSession().getAttribute("name") %>
</h1>

<%--<a href="<%=request.getContextPath()%>/logout" style="width: 85px;height:35px;z-index: 5;cursor: pointer;background-color: #d35b5b;color: #FFFFFF;border-radius: 10px;box-shadow: #6e6e6e;border: 1px solid #c77070;line-height: 35px;font-size: 15px;text-align: center">--%>
<%--  退出登录--%>
<%--</a>--%>

<%--<div class="header bg-main" style="position: fixed;top: 55px;left: 555px;z-index: 5;">--%>
<%--  <div class="logo margin-big-left fadein-top">--%>
<%--    <div style="line-height: 60px !important;height: 60px;display: inline-block">--%>
<%--      --%>
<%--    </div>--%>
<%--  </div>--%>

<%--  <div class="head-l">--%>
<%--    <a style="margin-left: 14px" class="button button-little bg-red" href="login.html"><span class="icon-power-off"></span> 退出登录</a>--%>
<%--  </div>--%>

<%--</div>--%>


<header>
  <div class="topHidden"></div>
  <div class="toolBase">
    <div class="BaseMark">
      <ul>
        <li class="first"><a href="SiteMap.html">站点地图</a></li>
        <li><a href="Complain.html">院长(信访)信箱</a></li>
        <li><a href="https://61.163.73.190/por/login_psw.csp" target="_blank">内部OA</a></li>
        <li><a href="news.html">人才招聘</a></li>
        <li><a href="Office-71.html">人事管理</a></li>
        <li><a href="History.html">网上院史馆</a></li>
        <li><a href="Message.html">在线留言</a></li>
        <li><a href="javascript:;" onClick="Kunyi.AddFavorite(window.location,document.title)">加入收藏</a></li>
      </ul>
      <div class="language">选择语言</div>
      <div class="langBtn animated"><i class="flag"></i>中文<i class="downBtn"></i>
        <a href="javasript:;"><img src="<%=request.getContextPath()%>/images/ico_003.png" class="animated" width="13" height="13" />English</a>
      </div>
    </div>
  </div>
  <div class="BaseMark logoBase"><a href="Index.html"><img src="<%=request.getContextPath()%>/images/img_logo_02.png" class="load" /></a>
  <div class="searchBase">
    <div class="itemBase">
      <div class="divType" data-state="0">全站内容</div>
      <ul>
        <li data-id="1">全站内容</li>
        <li data-id="2">医生查找</li>
        <li data-id="3">新闻动态</li>
      </ul>
    </div>
    <form method="get" action="Search.html" onSubmit="return Kunyi.CheckSearchForm()">
      <input type="hidden" id="Type" name="Type" value="1" />
      <input type="text" name="SearchWords" placeholder="请输入您要查找内容的关键字" value="" autocomplete="off"
             onFocus="Kunyi.cls(event)" onBlur="Kunyi.res(event)" maxlength="28" id="SearchWords" />
      <input type="submit" value="搜索" class="boxsub animated" />
    </form>
  </div>
  </div>
</header>




<nav>
  <div class="navBase">
    <div class="quickMenuBase" data-type="1">
      <div class="quickMenu01" >快捷菜单</div>
      <div class="quickMenu02 animated"></div>
      <div class="quickMenus" style="width:135px;position: fixed;left: 4px;top: 156px">
        <ul class="firstUl" style="margin-left: 0px">


<%--   --------------------------------------------------  专家介绍  ------------------------------------------      --%>
          <li class="first">
            <a href="getDoctors" target="right" class="firstA">
              专家介绍<i class="style04"></i><span></span>
            </a>
          </li>

<%--   --------------------------------------------------  预约挂号  ------------------------------------------      --%>
          <li class="first">
            <a href="getDoctorSchedules" target="right" class="firstA" >预约挂号<i class="style07"></i><span></span></a>
          </li>

  <%--   --------------------------------------------------  就诊记录  ------------------------------------------      --%>
          <li class="first last">
            <a href="getConsultationList" target="right" class="firstA">就诊记录<i class="style02"></i><span></span></a>
          </li>
  <%--   --------------------------------------------------  我的账户  ------------------------------------------      --%>
  <li class="first">
    <a href="showBackAccount" target="right" class="firstA">我的账户<i class="style05"></i><span></span></a>
  </li>


<%--   --------------------------------------------------  修改个人信息  ------------------------------------------      --%>
          <li class="first">
            <a href="showBackPatient"  target="right" class="firstA">个人信息<i class="style01" ></i><span></span></a>
          </li>





  <%--   --------------------------------------------------  公告信息？？？  ------------------------------------------      --%>
          <li class="first">
            <a href="<%=request.getContextPath()%>/admin/announcementManagement?identity=patient" target="right" class="firstA">公告信息<i class="style06"></i><span></span></a>
          </li>

  <%--   --------------------------------------------------  预约记录？？？  ------------------------------------------      --%>
            <li class="first">
              <a href="<%=request.getContextPath()%>/logout" class="firstA">退出登录<i class="style03"></i><span></span></a>
            </li>



        </ul>
      </div>
    </div>


    <div class="nav Inav">
      <ul>
        <li class="PMenu"><a href="index.html" class="PAMenu">首页</a></li>
        <li class="PMenu">
          <a href="jiuzhen.html" id="Nav_AMenu0" class="PAMenu" title="就诊指南">就诊指南</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a
                href="jianjie.html" id="Nav_AMenu1" class="PAMenu" title="医院概况">医院概况</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a href="kexue.html"
                                                                                                    id="Nav_AMenu2" class="PAMenu" title="科学研究">科学研究</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a
                href="NoticeList-110.html" id="Nav_AMenu3" class="PAMenu" title="医学教育">医学教育</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a
                href="NewsList-23.html" id="Nav_AMenu4" class="PAMenu" title="健康管理">健康管理</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a href="news.html"
                                                                                                    id="Nav_AMenu5" class="PAMenu" title="新闻动态">新闻动态</a>
        </li>
        <li class="PMenu"><img src="<%=request.getContextPath()%>/images/ico_014.png" class="animated" width="15" height="8" /><a
                href="Article-46.html" id="Nav_AMenu6" class="PAMenu" title="护理园地">护理园地</a>
        </li>
        <li class="PMenu"><a href="DisciplineNewsList-33.html" id="Nav_AMenu7" class="PAMenu" title="党群工作">党群工作</a>
        </li>
        <li class="PMenu"><a href="javascript:;" id="Nav_AMenu8" class="PAMenu">云医院</a></li>
      </ul>
    </div>
  </div>
</nav>





<section class="bannerBase BaseMark" style="width: 1220px; height: 860px;border:2px solid #eee5e5;">
  <div class="Banners">
    <%-- 内嵌网页   --%>
    <div class="admin" style="margin-left: -255px;height: 1500px;" >
      <%--        <iframe scrolling="auto" rameborder="0" src="doctorList.jsp" name="right" width="100%" height="100%"></iframe>--%>
      <iframe scrolling="auto" rameborder="0" src="getDoctors" name="right" width="100%" height="100%"></iframe>
    </div>
  </div>
</section>







<footer><img src="<%=request.getContextPath()%>/images/ico_036.png" width="35" class="load" height="18" id="QRMark" />
  <div class="menusBase">
    <div class="BaseMark">
      <dl>
        <dt><img src="<%=request.getContextPath()%>/images/ico_006.jpg" class="load" width="36" height="34" /><em>门诊服务</em><span>outpatient
              services</span></dt>
        <dd><a href="NewsDetail-449.html" title="预约流程" target="_blank">预约流程</a></dd>
        <dd><a href="NewsDetail-448.html" title="门诊须知" target="_blank">门诊须知</a></dd>
        <dd><a href="Article-57.html" title="院内导航" target="_blank">院内导航</a></dd>
      </dl>
      <dl>
        <dt><img src="<%=request.getContextPath()%>/images/ico_008.jpg" class="load" width="36" height="34" /><em>住院服务</em><span>hospitalized
              services</span></dt>
        <dd><a href="Article-56.html" title="住院须知" target="_blank">住院须知</a></dd>
        <dd><a href="NewsDetail-461.html" title="检查须知" target="_blank">检查须知</a></dd>
        <dd><a href="Article-56.html" title="住院清单" target="_blank">住院清单</a></dd>
      </dl>
      <dl>
        <dt><img src="<%=request.getContextPath()%>/images/ico_009.jpg" class="load" width="36" height="34" /><em>体检服务</em><span>examination
              services</span></dt>
        <dd><a href="NewsDetail-461.html" title="体检须知" target="_blank">体检须知</a></dd>
        <dd><a href="NewsDetail-7684.html" title="体检套餐查询" target="_blank">体检套餐查询</a></dd>
        <dd><a href="CheckupsInfo.html" title="体检报告查询" target="_blank">体检报告查询</a></dd>
      </dl>
      <div class="QRBtn"><img src="<%=request.getContextPath()%>/images/tempQR.jpg" class="load" width="85" height="85" /> <span>扫描关注官方微信号</span> <a
              href="javascript:void(0)" id="BtnQRMore">更多二维码</a></div>

      <div class="newsPaper">
        <div class="npTitle"><img src="<%=request.getContextPath()%>/images/ico_010.jpg" class="load" width="28"
                                  height="39" /><em>省医院报</em><span>内部资料 仅供阅读</span></div>
        <div class="DChange"><select class="DYear" id="ddlYears">
          <option value="0">年份</option>
          <option value="2017">2017年</option>
          <option value="2016">2016年</option>
          <option value="2015">2015年</option>
          <option value="2014">2014年</option>
        </select>
          <select class="DTime" id="ddlTimes">
            <option value="0">期数</option>
          </select>
        </div>
        <input class="newsPaperBtn animated" name="btnGoNewsPaper" id="btnGoNewsPaper" value="阅览" type="button" />
        <div class="clear"></div>
      </div>
      <div class="clear"></div>
    </div>
  </div>

  <div class="BottomHidden"></div>
  <div class="DWeibo"> <a href="javascript:;" class="weibo" title="新浪微博">新浪官方微博</a><a href="javascript:;"
                                                                                      class="tencent" title="腾讯微博">腾讯官方微博</a>
    <div class="clear"></div>
  </div>

  <div class="websiteInfo">
    <div class="info">主办单位：医院标题 &nbsp; &nbsp;综合服务电话：120&nbsp;&nbsp; &nbsp;急救中心电话：120 &nbsp; 传真：120 &nbsp; 地 址：地址地址地址
      &nbsp;<br /> 版权所有：医院标题 </div>
    <ul>
      <li class="first"><a href="jianjie.html" target="_blank">关于我们</a></li>
      <li><a href="Declaration.html" target="_blank">法律声明</a></li>
      <li><a href="SiteMap.html" target="_blank">网站地图</a></li>
      <li><a href="Article-57.html" target="_blank">联系我们</a></li>
      <li><a href="Complain.html" target="_blank">院长(信访)信箱</a></li>
    </ul>
    <div class="clear"></div>
    <p> &copy;2015-
      <script language="javascript" type="text/javascript">document.write(new Date().getFullYear());</script>. All
      Rights Reserved. <a href="http://www.miitbeian.gov.cn/publish/query/indexFirst.action"
                          target="_blank">备案号0000001 </a></a>
    </p>
    <select id="ddlLinks">
      <option value="0"><span>友情链接</span> HYPERLINK</option>
      <option value="http://www.chinapop.gov.cn/">中华人民共和国卫生和计划生育委员会</option>
    </select>
  </div>
</footer>
<div id="Footer_CodeDiv">
  <script type="text/javascript">
    // function tuichu(){
    //
    // }








    var _bdhmProtocol = (("https:" == document.location.protocol) ? " https://" : " http://");
    document.write(unescape("%3Cscript src='" + _bdhmProtocol + "hm.baidu.com/h.js%3F4a1d36386e8734a5fd29acec9114818d' type='text/javascript'%3E%3C/script%3E"));
    document.write(unescape("%3Cscript src='" + _bdhmProtocol + "hm.baidu.com/h.js%3Fafd2ae44e23648da4e8a81a7b1349be4' type='text/javascript'%3E%3C/script%3E"));
  </script>
</div>
<script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/Kunyi.Common.js"></script>
<script language="javascript" type="text/javascript" src="<%=request.getContextPath()%>/js/Kunyi.Index.js"></script>
</body>

</html>