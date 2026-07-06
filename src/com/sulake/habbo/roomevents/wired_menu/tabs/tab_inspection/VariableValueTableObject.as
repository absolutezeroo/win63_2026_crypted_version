package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class VariableValueTableObject implements ITableObject
   {
      
      private var _highlightChanges:Boolean;
      
      private var _SafeStr_5878:WiredVariable;
      
      private var _SafeStr_4717:int;
      
      private var _SafeStr_7662:Boolean;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function VariableValueTableObject(param1:WiredVariable, param2:int, param3:Boolean, param4:Boolean, param5:HabboUserDefinedRoomEvents)
      {
         super();
         _SafeStr_5878 = param1;
         _SafeStr_4717 = param2;
         _SafeStr_7662 = param3;
         _highlightChanges = param4;
         _roomEvents = param5;
      }
      
      public static function createVariableValueCell(param1:WiredVariable, param2:int, param3:HabboUserDefinedRoomEvents, param4:Boolean, param5:Boolean) : TableCell
      {
         var _loc7_:Boolean = false;
         var _loc8_:String = null;
         var _loc6_:_SafeCls_85 = param3.localization;
         if(param1.hasValue)
         {
            _loc7_ = param2 == 2147483647 || param2 == -2147483648;
            if(_loc7_)
            {
               return new TableCell(TableCell._SafeStr_4589,_loc6_.getLocalization("wiredmenu.inspection.flash_restriction.text"),false,false,null,null,false,_loc6_.getLocalization("wiredmenu.inspection.flash_restriction.desc"),16734003);
            }
            _loc8_ = Util.variableValueWithString(param1,param2);
            return new TableCell(TableCell._SafeStr_4589,_loc8_,param1.canWriteValue && param5,true,String(param2),null,param4);
         }
         return new TableCell(TableCell._SafeStr_4589,"");
      }
      
      public function get identifier() : String
      {
         return _SafeStr_5878.variableId;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:VariableValueTableObject = param2 as VariableValueTableObject;
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE)
         {
            return _SafeStr_5878.variableName != _loc3_.variable.variableName;
         }
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE)
         {
            if(_SafeStr_7662 != _loc3_.canModify)
            {
               return true;
            }
            if(_SafeStr_5878.hasValue != _loc3_.variable.hasValue)
            {
               return true;
            }
            if(!_SafeStr_5878.hasValue)
            {
               return false;
            }
            return _SafeStr_4717 != _loc3_.value || Util.getConnectedText(variable,_SafeStr_4717) != Util.getConnectedText(_loc3_.variable,_loc3_.value);
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return isPropertyUpdated(WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE,param1) || isPropertyUpdated(WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE,param1);
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE)
         {
            return new TableCell(TableCell._SafeStr_4589,_SafeStr_5878.variableName,false,true,_SafeStr_5878.variableName);
         }
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE)
         {
            return createVariableValueCell(_SafeStr_5878,_SafeStr_4717,_roomEvents,_highlightChanges,_SafeStr_7662);
         }
         return null;
      }
      
      private function loc(param1:String) : String
      {
         return _roomEvents.localization.getLocalization(param1);
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_5878;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function get canModify() : Boolean
      {
         return _SafeStr_7662;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5878 = "_-Zu"
 * @identifier _SafeStr_7662 = "_-QJ"
 */
