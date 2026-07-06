package com.sulake.habbo.ui.widget.chooser.users
{
   import com.sulake.habbo.ui.widget.chooser.ChooserItem;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class UsersChooserTableObject implements ITableObject
   {
      
      private var _SafeStr_5494:ChooserItem;
      
      public function UsersChooserTableObject(param1:ChooserItem)
      {
         super();
         _SafeStr_5494 = param1;
      }
      
      public function get chooserItem() : ChooserItem
      {
         return _SafeStr_5494;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_5494.type + "-" + _SafeStr_5494.id;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case UsersView.COLUMN_USER_NAME:
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_5494.name,false,true);
            case UsersView.COLUMN_TYPE:
               return new TableCell(TableCell._SafeStr_4589,"${new_user_chooser.usertype." + _SafeStr_5494.type + "}");
            default:
               return null;
         }
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_5494 = "_-W1x"
 */
