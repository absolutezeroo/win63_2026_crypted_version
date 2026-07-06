package com.sulake.habbo.roomevents.wired_menu.variables_management.overview
{
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2427._SafeCls_2724;
   import _SafePkg_4074.WiredUserVariablesElement;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection.VariableValueTableObject;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class VariableManagementOverviewTableObject implements ITableObject
   {
      
      private var _SafeStr_4593:VariableManagementOverviewController;
      
      private var _SafeStr_4896:WiredUserVariablesElement;
      
      private var _SafeStr_5878:WiredVariable;
      
      public function VariableManagementOverviewTableObject(param1:VariableManagementOverviewController, param2:WiredUserVariablesElement, param3:WiredVariable)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4896 = param2;
         _SafeStr_5878 = param3;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_4896.entityType + "-" + _SafeStr_4896.entityId;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case "usertype":
               return new TableCell(TableCell._SafeStr_4589,localize("wiredfurni.params.usertype." + _SafeStr_4896.entityType));
            case "name":
               if(_SafeStr_4896.entityType == 1)
               {
                  return new TableCell(TableCell._SafeStr_6167,_SafeStr_4896.entityName,false,true,null,onClickUsername);
               }
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_4896.entityName,false,true);
               break;
            case "creation_time":
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_4896.storage.creationTimeStr,false,true);
            case "last_update_time":
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_4896.storage.lastUpdateTimeStr,false,true);
            case "value":
               return VariableValueTableObject.createVariableValueCell(_SafeStr_5878,_SafeStr_4896.storage.value,_SafeStr_4593.roomEvents,false,false);
            case "manage":
               return new TableCell(TableCell._SafeStr_6167,localize("wiredmenu.variable_management.manage"),false,false,null,onClickManage);
            default:
               return null;
         }
      }
      
      private function onClickUsername() : void
      {
         _SafeStr_4593.send(new _SafeCls_2154(_SafeStr_4896.entityId,true));
      }
      
      private function onClickManage() : void
      {
         _SafeStr_4593.send(new _SafeCls_2724(_SafeStr_4896.entityType,_SafeStr_4896.entityId));
      }
      
      private function localize(param1:String) : String
      {
         return localization.getLocalization(param1);
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4593.localizationManager;
      }
      
      public function get element() : WiredUserVariablesElement
      {
         return _SafeStr_4896;
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_5878;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:VariableManagementOverviewTableObject = param2 as VariableManagementOverviewTableObject;
         if(param1 == "creation_time")
         {
            return _SafeStr_4896.storage.creationTime != _loc3_.element.storage.creationTime;
         }
         if(param1 == "last_update_time")
         {
            return _SafeStr_4896.storage.lastUpdateTime != _loc3_.element.storage.lastUpdateTime;
         }
         if(param1 == "value")
         {
            return _SafeStr_4896.storage.value != _loc3_.element.storage.value || _SafeStr_5878.hasValue != _loc3_.variable.hasValue;
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return isPropertyUpdated("creation_time",param1) || isPropertyUpdated("last_update_time",param1) || isPropertyUpdated("value",param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2724 = "_-w1a"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2427 = "_-d1o"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4896 = "_-P1X"
 * @identifier _SafeStr_5878 = "_-Zu"
 * @identifier _SafeStr_6167 = "_-X2c"
 */
