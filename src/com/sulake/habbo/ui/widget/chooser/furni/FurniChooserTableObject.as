package com.sulake.habbo.ui.widget.chooser.furni
{
   import com.sulake.habbo.ui.widget.chooser.ChooserItem;
   import com.sulake.habbo.utils._SafeCls_1824;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class FurniChooserTableObject implements ITableObject
   {
      
      private var _SafeStr_5494:ChooserItem;
      
      public function FurniChooserTableObject(param1:ChooserItem)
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
         return _SafeStr_5494.category + "-" + _SafeStr_5494.id;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case FurniView.COLUMN_FURNI_NAME:
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_5494.name,false,true);
            case FurniView.COLUMN_FURNI_OWNER:
               if(_SafeStr_5494.owner == null || _SafeCls_1824.isBuilderClubId(_SafeStr_5494.id) || _SafeCls_1824.isTempId(_SafeStr_5494.id))
               {
                  return new TableCell(TableCell._SafeStr_4589,"-");
               }
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_5494.owner,false,true);
               break;
            case FurniView.COLUMN_ID:
               return new TableCell(TableCell._SafeStr_4589,_SafeStr_5494.id + "",false,true);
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
 * @identifier _SafeCls_1824 = "_-Q1B"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_5494 = "_-W1x"
 */
