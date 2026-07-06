package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_2538._SafeCls_4476;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class ErrorDataTableObject implements ITableObject
   {
      
      private var _SafeStr_10030:WiredMenuMonitorTab;
      
      private var _SafeStr_4556:_SafeCls_4476;
      
      private var _localization:_SafeCls_85;
      
      public function ErrorDataTableObject(param1:WiredMenuMonitorTab, param2:_SafeCls_4476, param3:_SafeCls_85)
      {
         super();
         _SafeStr_10030 = param1;
         _SafeStr_4556 = param2;
         _localization = param3;
      }
      
      private static function convertTimestamp(param1:Number) : String
      {
         var _loc2_:Date = new Date(param1);
         var _loc6_:int = _loc2_.fullYear;
         var _loc5_:int = _loc2_.month + 1;
         var _loc8_:int = _loc2_.date;
         var _loc3_:int = _loc2_.hours;
         var _loc7_:int = _loc2_.minutes;
         var _loc4_:int = _loc2_.seconds;
         return _loc6_ + "-" + addLeadingZero(_loc5_) + "-" + addLeadingZero(_loc8_) + " " + addLeadingZero(_loc3_) + ":" + addLeadingZero(_loc7_) + ":" + addLeadingZero(_loc4_);
      }
      
      private static function addLeadingZero(param1:int) : String
      {
         return param1 < 10 ? "0" + param1.toString() : param1.toString();
      }
      
      public function get data() : _SafeCls_4476
      {
         return _SafeStr_4556;
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_4556.errorId);
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:_SafeCls_4476 = (param2 as ErrorDataTableObject).data;
         switch(param1)
         {
            case WiredMenuMonitorTab._SafeStr_10089:
               return _SafeStr_4556.throwCount != _loc3_.throwCount;
            case WiredMenuMonitorTab.LOG_COLUMN_LATEST:
               return _SafeStr_4556.msSinceLastOccurrence != _loc3_.msSinceLastOccurrence;
            default:
               return false;
         }
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         var _loc2_:_SafeCls_4476 = (param1 as ErrorDataTableObject).data;
         return _SafeStr_4556.msSinceLastOccurrence != _loc2_.msSinceLastOccurrence || _SafeStr_4556.throwCount != _loc2_.throwCount;
      }
      
      public function onLinkClicked() : void
      {
         _SafeStr_10030.onErrorLinkClicked(_SafeStr_4556);
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case WiredMenuMonitorTab.LOG_COLUMN_TYPE:
               return new TableCell(TableCell._SafeStr_6167,_SafeStr_4556.errorName,false,false,null,onLinkClicked);
            case WiredMenuMonitorTab._SafeStr_10255:
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_4556.category);
            case WiredMenuMonitorTab._SafeStr_10089:
               return new TableCell(TableCell._SafeStr_4589,String(_SafeStr_4556.throwCount));
            case WiredMenuMonitorTab.LOG_COLUMN_LATEST:
               if(_SafeStr_4556.msSinceLastOccurrence < 0)
               {
                  return new TableCell(TableCell._SafeStr_4589,"/");
               }
               return new TableCell(TableCell._SafeStr_4589,FriendlyTime.getFriendlyTime(_localization,_SafeStr_4556.msSinceLastOccurrence / 1000,".ago",3),false,false,null,null,false,timestampString);
               break;
            default:
               return null;
         }
      }
      
      private function get timestampString() : String
      {
         var _loc1_:Number = new Date().time - _SafeStr_4556.msSinceLastOccurrence;
         _loc1_ -= _loc1_ % 1000;
         return convertTimestamp(_loc1_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_4476 = "_-Qa"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_6167 = "_-X2c"
 * @identifier _SafeStr_10030 = "_-PW"
 * @identifier _SafeStr_10089 = "_-EL"
 * @identifier _SafeStr_10255 = "_-86"
 */
