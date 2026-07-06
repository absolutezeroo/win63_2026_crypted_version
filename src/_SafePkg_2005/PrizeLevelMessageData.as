package _SafePkg_2005
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class PrizeLevelMessageData
   {
      
      private var _SafeStr_7518:int;
      
      private var _SafeStr_9036:int;
      
      private var _prizes:Array;
      
      public function PrizeLevelMessageData(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_7518 = param1.readInteger();
         _SafeStr_9036 = param1.readInteger();
         _prizes = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _prizes.push(new PrizeMessageData(param1));
            _loc3_++;
         }
         _prizes.sortOn("productCode",1);
      }
      
      public function get prizeLevelId() : int
      {
         return _SafeStr_7518;
      }
      
      public function get probabilityDenominator() : int
      {
         return _SafeStr_9036;
      }
      
      public function get prizes() : Array
      {
         return _prizes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafeStr_7518 = "_-c12"
 * @identifier _SafeStr_9036 = "_-ZK"
 */
