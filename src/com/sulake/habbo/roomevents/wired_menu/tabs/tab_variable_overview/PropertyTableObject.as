package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class PropertyTableObject implements ITableObject
   {
      
      private var _SafeStr_7608:String;
      
      private var _SafeStr_4717:String;
      
      private var _localization:_SafeCls_85;
      
      private var _SafeStr_9062:Boolean;
      
      public function PropertyTableObject(param1:String, param2:Object, param3:_SafeCls_85, param4:Boolean = false)
      {
         super();
         _SafeStr_7608 = param1;
         _localization = param3;
         _SafeStr_9062 = param4;
         var _loc5_:String = param2 as String;
         var _loc6_:Boolean = param2 as Boolean;
         if(_loc5_ != null)
         {
            _SafeStr_4717 = _loc5_;
         }
         else if(_loc6_ != null)
         {
            _SafeStr_4717 = param3.getLocalization("wiredmenu.bool." + (_loc6_ ? "yes" : "no"));
         }
         else if(param2 is int)
         {
            _SafeStr_4717 = String(param2 as int);
         }
         else
         {
            _SafeStr_4717 = "";
         }
      }
      
      public function get identifier() : String
      {
         return _SafeStr_7608;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:PropertyTableObject = param2 as PropertyTableObject;
         if(param1 == WiredMenuOverviewTab.PROPERTIES_COLUMN_VALUE)
         {
            return _SafeStr_4717 != _loc3_.value;
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         var _loc2_:PropertyTableObject = param1 as PropertyTableObject;
         return _SafeStr_4717 != _loc2_.value;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         if(param1 == WiredMenuOverviewTab.PROPERTIES_COLUMN_PROPERTY)
         {
            return new TableCell(TableCell._SafeStr_4589,_localization.getLocalization("wiredmenu.variable_overview.properties." + _SafeStr_7608));
         }
         if(param1 == WiredMenuOverviewTab.PROPERTIES_COLUMN_VALUE)
         {
            return new TableCell(TableCell._SafeStr_4589,_SafeStr_4717,false,_SafeStr_9062);
         }
         return null;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_7608 = "_-626"
 * @identifier _SafeStr_9062 = "_-Iz"
 */
