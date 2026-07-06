package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class TextTableObject implements ITableObject
   {
      
      private var _SafeStr_4717:int;
      
      private var _text:String;
      
      public function TextTableObject(param1:int, param2:String)
      {
         super();
         _SafeStr_4717 = param1;
         _text = param2;
      }
      
      public function get identifier() : String
      {
         return String(_SafeStr_4717);
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:TextTableObject = param2 as TextTableObject;
         if(param1 == WiredMenuOverviewTab._SafeStr_9408)
         {
            return _text != _loc3_.text;
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         var _loc2_:TextTableObject = param1 as TextTableObject;
         return _text != _loc2_.text;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         if(param1 == WiredMenuOverviewTab._SafeStr_10294)
         {
            return new TableCell(TableCell._SafeStr_4589,String(_SafeStr_4717),false,true);
         }
         if(param1 == WiredMenuOverviewTab._SafeStr_9408)
         {
            return new TableCell(TableCell._SafeStr_4589,text,false,true);
         }
         return null;
      }
      
      public function get text() : String
      {
         return _text;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_9408 = "_-l1w"
 * @identifier _SafeStr_10294 = "_-HS"
 */
