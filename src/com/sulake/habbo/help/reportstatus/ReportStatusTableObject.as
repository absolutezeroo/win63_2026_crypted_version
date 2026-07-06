package com.sulake.habbo.help.reportstatus
{
   import _SafePkg_2056._SafeCls_2648;
   import com.sulake.habbo.help.MyReportStatus;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   import flash.globalization.DateTimeFormatter;
   
   public class ReportStatusTableObject implements ITableObject
   {
      
      private var _myReportStatus:MyReportStatus;
      
      private var _SafeStr_5626:_SafeCls_2648;
      
      private var _SafeStr_7224:DateTimeFormatter;
      
      private var _SafeStr_7987:Object;
      
      public function ReportStatusTableObject(param1:MyReportStatus, param2:_SafeCls_2648)
      {
         super();
         _myReportStatus = param1;
         _SafeStr_5626 = param2;
         _SafeStr_7224 = new DateTimeFormatter("i-default");
         _SafeStr_7224.setDateTimePattern("dd/MM/yyyy");
         _SafeStr_7987 = getReportedUserDeleted(_SafeStr_5626.reportedAccountName);
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_5626.id);
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         return true;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return true;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         var _loc2_:String = null;
         var _loc3_:TableCell = null;
         switch(param1)
         {
            case MyReportStatus.COLUMN_REPORT_DATE:
               _loc2_ = _SafeStr_7224.format(new Date(_SafeStr_5626.creationTime));
               return new TableCell(TableCell._SafeStr_4589,_loc2_);
            case MyReportStatus.COLUMN_REPORTED_ACCOUNT:
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_7987.userName,false,false,null,null,false,null,_SafeStr_7987.textColor);
            case MyReportStatus.COLUMN_REASON:
               return new TableCell(TableCell._SafeStr_4589,_myReportStatus.localize("help.cfh.topic." + _SafeStr_5626.userCategory));
            case MyReportStatus.COLUMN_APPEAL_STATUS:
               _loc3_ = new TableCell(TableCell._SafeStr_4589,statusText);
               if(!_SafeStr_7987.deleted)
               {
                  _loc3_.setExtraBtn("icons_info_grey",onExtraClick);
               }
               return _loc3_;
            default:
               return null;
         }
      }
      
      private function onExtraClick() : void
      {
         _myReportStatus.clickInfoButton(this);
      }
      
      private function get statusText() : String
      {
         if(_SafeStr_5626.appealStatus == _SafeCls_2648._SafeStr_10211)
         {
            return _myReportStatus.localize("report.status.state.appealed");
         }
         if(_SafeStr_5626.closeTime != -1)
         {
            return _myReportStatus.localize("report.status.state.decided");
         }
         return _myReportStatus.localize("report.status.state.pending");
      }
      
      private function getReportedUserDeleted(param1:String) : Object
      {
         var _loc2_:Boolean = param1 == null || param1 == "";
         var _loc4_:String = _loc2_ ? _myReportStatus.localize("report.status.deleted","Deleted") : param1;
         var _loc3_:int = _loc2_ ? 13762560 : 0;
         return {
            "deleted":_loc2_,
            "userName":_loc4_,
            "textColor":_loc3_
         };
      }
      
      public function get message() : _SafeCls_2648
      {
         return _SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2648 = "_-MS"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_7224 = "_-ow"
 * @identifier _SafeStr_7987 = "_-V2Y"
 * @identifier _SafeStr_10211 = "_-R2G"
 */
