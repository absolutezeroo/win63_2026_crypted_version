package com.sulake.habbo.help
{
   import _SafePkg_1872._SafeCls_3470;
   import _SafePkg_2056._SafeCls_2648;
   import _SafePkg_2056._SafeCls_3848;
   import _SafePkg_1753._SafeCls_1752;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.help.reportstatus.ReportStatusTableObject;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.globalization.DateTimeFormatter;
   
   public class MyReportStatus implements _SafeCls_47
   {
      
      public static var COLUMN_REPORT_DATE:String = "report_date";
      
      public static var COLUMN_REPORTED_ACCOUNT:String = "account";
      
      public static var COLUMN_REASON:String = "reason";
      
      public static var COLUMN_APPEAL_STATUS:String = "appeal_status";
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_1828;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_5262:TableView;
      
      private var _shownObject:ReportStatusTableObject;
      
      private var _SafeStr_6673:Boolean;
      
      private var _SafeStr_4815:_SafeCls_3721;
      
      private var _SafeStr_7224:DateTimeFormatter;
      
      public function MyReportStatus(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _SafeStr_7224 = new DateTimeFormatter("i-default");
         _SafeStr_7224.setDateTimePattern("dd/MM/yyyy");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_5262)
         {
            _SafeStr_5262.dispose();
            _SafeStr_5262 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _shownObject = null;
         if(_SafeStr_4815)
         {
            _SafeStr_4815.dispose();
            _SafeStr_4815 = null;
         }
         _SafeStr_6673 = false;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openWindow(param1:_SafeCls_1752) : void
      {
         dispose();
         _disposed = false;
         _window = _habboHelp.getXmlWindow("my_reports") as _SafeCls_1828;
         _SafeStr_4815 = _window.findChildByName("status_info_bubble") as _SafeCls_3721;
         _window.desktop.addChild(_SafeStr_4815);
         _SafeStr_4815.visible = false;
         appealButton.addEventListener("WME_CLICK",onClickAppeal);
         _window.center();
         _window.procedure = windowEventHandler;
         createTable();
         var _loc2_:_SafeCls_3848 = param1.getParser() as _SafeCls_3848;
         setTableObjects(_loc2_.messages);
      }
      
      public function createTable() : void
      {
         _SafeStr_5262 = new TableView(_habboHelp.windowManager,reportsTableContainer);
         var _loc1_:Array = [new TableColumn(COLUMN_REPORT_DATE,localize("report.status.col.report_date"),0.26,"left"),new TableColumn(COLUMN_REPORTED_ACCOUNT,localize("report.status.col.reported_account"),0.18,"left"),new TableColumn(COLUMN_REASON,localize("report.status.col.reason"),0.38,"left"),new TableColumn(COLUMN_APPEAL_STATUS,localize("report.status.col.appeal_status"),0.18,"left")];
         _SafeStr_5262.initialize(Vector.<TableColumn>(_loc1_),true,false);
         _SafeStr_5262.onRowHoveredCallback = onRowHover;
      }
      
      public function setTableObjects(param1:Vector.<_SafeCls_2648>) : void
      {
         var message:_SafeCls_2648;
         var messages:Vector.<_SafeCls_2648> = param1;
         var tableObjects:Vector.<ITableObject> = new Vector.<ITableObject>();
         messages.sort(function(param1:_SafeCls_2648, param2:_SafeCls_2648):int
         {
            if(param1.creationTime > param2.creationTime)
            {
               return -1;
            }
            if(param1.creationTime < param2.creationTime)
            {
               return 1;
            }
            return 0;
         });
         for each(message in messages)
         {
            tableObjects.push(new ReportStatusTableObject(this,message));
         }
         _SafeStr_5262.setObjects(tableObjects);
      }
      
      public function localize(param1:String, param2:String = null) : String
      {
         return _habboHelp.localization.getLocalization(param1,param2 ?? param1);
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK" || !param2)
         {
            return;
         }
         var _loc3_:String = param2.name;
         if("header_button_close" === _loc3_)
         {
            dispose();
         }
      }
      
      private function onRowHover(param1:ReportStatusTableObject) : void
      {
         if(param1 != null && _shownObject != param1 && _SafeStr_6673)
         {
            setFocusRow(param1);
         }
      }
      
      public function clickInfoButton(param1:ReportStatusTableObject) : void
      {
         _SafeStr_6673 = !_SafeStr_6673;
         setFocusRow(_SafeStr_6673 ? param1 : null);
      }
      
      private function setFocusRow(param1:ReportStatusTableObject) : void
      {
         if(param1 == _shownObject)
         {
            return;
         }
         _shownObject = param1;
         _SafeStr_4815.visible = _shownObject != null;
         if(_SafeStr_4815.visible)
         {
            refreshBubbleUI();
            relocateBubbleAndFocus();
         }
      }
      
      private function refreshBubbleUI() : void
      {
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc7_:String = null;
         var _loc4_:_SafeCls_2648 = _shownObject.message;
         var _loc6_:Boolean = _loc4_.appealStatus != _SafeCls_2648._SafeStr_10265;
         var _loc5_:Boolean = _loc6_ ? _loc4_.appealResolutionTime != -1 : _loc4_.closeTime != -1;
         var _loc10_:String = _loc6_ ? (_loc5_ ? _SafeStr_7224.format(new Date(_loc4_.appealResolutionTime)) : "-") : (_loc5_ ? _SafeStr_7224.format(new Date(_loc4_.closeTime)) : "-");
         var _loc3_:String = _loc6_ ? "report.status.info.appealed" : "report.status.info.reported";
         if(_loc5_)
         {
            _loc8_ = _loc4_.sanctioned ? "report.status.info.action" : "report.status.info.no_action";
            actionDescText.text = localize(getActionExplanation(_loc4_.sanctioned,_loc4_.sanctionGivenByAutoModeration,_loc4_.appealStatus));
         }
         else
         {
            _loc8_ = "report.status.info.sanction_pending";
            actionDescText.text = "";
         }
         actionText.text = localize(_loc8_);
         createdKeyText.text = localize(_loc3_);
         var _loc1_:Number = _loc6_ ? _loc4_.appealCreationTime : _loc4_.creationTime;
         reportedDateText.text = _SafeStr_7224.format(new Date(_loc1_));
         decisionDateText.text = _loc10_;
         var _loc2_:Boolean = _loc4_.appealStatus == _SafeCls_2648._SafeStr_10265 && _loc5_ && !_loc4_.sanctioned;
         if(_loc2_)
         {
            appealButton.enable();
         }
         else
         {
            appealButton.disable();
         }
         if(_loc4_.sanctioned)
         {
            _loc9_ = _habboHelp.getProperty("zendesk.url");
            _loc7_ = _habboHelp.localization.getLocalizationWithParams("report.status.info.sanction_help","","url",_loc9_);
            sanctionInfoText.text = _loc7_;
            sanctionInfoText.initializeLinkStyle();
            sanctionInfoText.addEventListener("WE_LINK",onClickHtmlLink);
         }
         else
         {
            sanctionInfoText.text = "";
         }
      }
      
      private function onClickHtmlLink(param1:_SafeCls_1884) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function onClickAppeal(param1:WindowMouseEvent) : void
      {
         if(_shownObject == null)
         {
            return;
         }
         _habboHelp.sendMessage(new _SafeCls_3470(_shownObject.message.id));
         appealButton.disable();
      }
      
      private function getActionExplanation(param1:Boolean, param2:Boolean, param3:int) : String
      {
         if(param3 == _SafeCls_2648._SafeStr_10353)
         {
            return "report.status.info.appeal.action";
         }
         if(param3 == _SafeCls_2648._SafeStr_10390)
         {
            return "report.status.info.appeal.no_action";
         }
         return param2 ? (param1 ? "report.status.info.auto_moderated.action" : "report.status.info.auto_moderated.no_action") : (param1 ? "report.status.info.manually_moderated.action" : "report.status.info.manually_moderated.no_action");
      }
      
      private function relocateBubbleAndFocus() : void
      {
         var _loc1_:Rectangle = _SafeStr_5262.getGlobalRowRectangle(_shownObject);
         _SafeStr_4815.position = new Point(_loc1_.x + _loc1_.width - 2,_loc1_.y + _loc1_.height / 2 - _SafeStr_4815.height / 2);
         _SafeStr_4815.activate();
      }
      
      private function get reportsTableContainer() : _SafeCls_1828
      {
         return _window.findChildByName("reports_table_cont") as _SafeCls_1828;
      }
      
      private function get reportedDateText() : ITextWindow
      {
         return _SafeStr_4815.findChildByName("reported_date_txt") as ITextWindow;
      }
      
      private function get decisionDateText() : ITextWindow
      {
         return _SafeStr_4815.findChildByName("decision_date_txt") as ITextWindow;
      }
      
      private function get createdKeyText() : ITextWindow
      {
         return _SafeStr_4815.findChildByName("created_key_txt") as ITextWindow;
      }
      
      private function get actionText() : ITextWindow
      {
         return _SafeStr_4815.findChildByName("action_txt") as ITextWindow;
      }
      
      private function get actionDescText() : ITextWindow
      {
         return _SafeStr_4815.findChildByName("action_desc_txt") as ITextWindow;
      }
      
      private function get appealButton() : _SafeCls_2013
      {
         return _SafeStr_4815.findChildByName("appeal_button") as _SafeCls_2013;
      }
      
      private function get sanctionInfoText() : _SafeCls_2117
      {
         return _SafeStr_4815.findChildByName("sanction_info_txt") as _SafeCls_2117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1752 = "_-UP"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2648 = "_-MS"
 * @identifier _SafeCls_3470 = "_-TL"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeCls_3848 = "_-uc"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4815 = "_-n1N"
 * @identifier _SafeStr_5262 = "_-n1C"
 * @identifier _SafeStr_6673 = "_-P1z"
 * @identifier _SafeStr_7224 = "_-ow"
 * @identifier _SafeStr_10265 = "_-O23"
 * @identifier _SafeStr_10353 = "_-7b"
 * @identifier _SafeStr_10390 = "_-e5"
 */
