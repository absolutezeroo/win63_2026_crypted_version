package com.sulake.habbo.roomevents.wired_trading.transactions.overview
{
   import _SafePkg_2407._SafeCls_2686;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_2640.WiredTransactionInfo;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class TransactionTableObject implements ITableObject
   {
      
      private var _SafeStr_4593:WiredTransactionLogsController;
      
      private var _transactionInfo:WiredTransactionInfo;
      
      public function TransactionTableObject(param1:WiredTransactionLogsController, param2:WiredTransactionInfo)
      {
         super();
         _SafeStr_4593 = param1;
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
            case "type":
               return new TableCell(TableCell._SafeStr_4589,localize("wired_transactions.type." + _transactionInfo.transactionType));
            case "timestamp":
               return new TableCell(TableCell._SafeStr_4589,_transactionInfo.readableTimestamp);
            case "username":
               return new TableCell(TableCell._SafeStr_6167,_transactionInfo.userName,false,true,null,onClickUsername);
            case "deposits":
               return new TableCell(TableCell._SafeStr_4589,summarize(_transactionInfo.depositFurniCount,_transactionInfo.depositCoinsCount));
            case "withdraws":
               return new TableCell(TableCell._SafeStr_4589,summarize(_transactionInfo.withdrawFurniCount,_transactionInfo.withdrawCoinsCount));
            case "chests":
               return new TableCell(TableCell._SafeStr_4589,_transactionInfo.chestCount + "");
            case "details":
               return new TableCell(TableCell._SafeStr_6167,localize("wiredchests.logs.details_text"),false,false,null,onClickDetails);
            default:
               return null;
         }
      }
      
      private function onClickUsername() : void
      {
         _SafeStr_4593.send(new _SafeCls_2154(_transactionInfo.userId,true));
      }
      
      private function onClickDetails() : void
      {
         _SafeStr_4593.send(new _SafeCls_2686(_transactionInfo.transactionId));
      }
      
      private function localize(param1:String) : String
      {
         return localization.getLocalization(param1);
      }
      
      private function summarize(param1:int, param2:int) : String
      {
         if(param1 <= 0 && param2 <= 0)
         {
            return "-";
         }
         if(param1 > 0 && param2 == 0)
         {
            return localization.getLocalizationWithParams("wiredchests.logs.only_furni","","amount",param1);
         }
         if(param1 == 0 && param2 > 0)
         {
            return localization.getLocalizationWithParams("wiredchests.logs.only_coins","","amount",param2);
         }
         return localization.getLocalizationWithParams("wiredchests.logs.furni_and_coins","","amount",param1,"amount2",param2);
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4593.localizationManager;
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
 * @identifier _SafeCls_2686 = "_-q1y"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2407 = "_-9a"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6167 = "_-X2c"
 */
