package com.sulake.habbo.roomevents.wired_menu.tabs.tab_chests
{
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_2640.WiredTransactionInfo;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class TransactionPreviewTableObject implements ITableObject
   {
      
      private var _chestsTab:WiredMenuChestsTab;
      
      private var _transactionInfo:WiredTransactionInfo;
      
      public function TransactionPreviewTableObject(param1:WiredMenuChestsTab, param2:WiredTransactionInfo)
      {
         super();
         _chestsTab = param1;
         _transactionInfo = param2;
      }
      
      public function get identifier() : String
      {
         return _transactionInfo.transactionId + "";
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case WiredMenuChestsTab.LOG_COLUMN_TYPE:
               return new TableCell(TableCell._SafeStr_4589,localize("transaction.type." + _transactionInfo.transactionType));
            case WiredMenuChestsTab.LOG_COLUMN_USERNAME:
               return new TableCell(TableCell._SafeStr_6167,_transactionInfo.userName,false,true,null,onClickUsername);
            case WiredMenuChestsTab._SafeStr_9661:
               return new TableCell(TableCell._SafeStr_4589,summarize(_transactionInfo.depositFurniCount,_transactionInfo.depositCoinsCount));
            case WiredMenuChestsTab.LOG_COLUMN_WITHDRAWS:
               return new TableCell(TableCell._SafeStr_4589,summarize(_transactionInfo.withdrawFurniCount,_transactionInfo.withdrawCoinsCount));
            default:
               return null;
         }
      }
      
      private function summarize(param1:int, param2:int) : String
      {
         if(param1 <= 0 && param2 <= 0)
         {
            return "-";
         }
         if(param1 > 0 && param2 == 0)
         {
            return localization.getLocalizationWithParams("wiredmenu.chests.room_logs.only_furni","","amount",param1);
         }
         if(param1 == 0 && param2 > 0)
         {
            return localization.getLocalizationWithParams("wiredmenu.chests.room_logs.only_coins","","amount",param2);
         }
         return localization.getLocalizationWithParams("wiredmenu.chests.room_logs.furni_and_coins","","amount",param1,"amount2",param2);
      }
      
      private function onClickUsername() : void
      {
         _chestsTab.controller.send(new _SafeCls_2154(_transactionInfo.userId,true));
      }
      
      private function localize(param1:String) : String
      {
         return _chestsTab.controller.localizationManager.getLocalization("wiredmenu.chests." + param1);
      }
      
      private function get localization() : _SafeCls_85
      {
         return _chestsTab.controller.localizationManager;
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
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_6167 = "_-X2c"
 * @identifier _SafeStr_9661 = "_-mv"
 */
