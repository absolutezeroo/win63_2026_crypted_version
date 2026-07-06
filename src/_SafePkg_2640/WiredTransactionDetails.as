package _SafePkg_2640
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   
   public class WiredTransactionDetails
   {
      
      private var _transactionInfo:WiredTransactionInfo;
      
      private var _SafeStr_8460:Vector.<int>;
      
      private var _SafeStr_8662:_SafeCls_481;
      
      private var _SafeStr_8739:_SafeCls_481;
      
      private var _SafeStr_10134:Boolean;
      
      public function WiredTransactionDetails(param1:IMessageDataWrapper)
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:ChestItemType = null;
         var _loc3_:int = 0;
         super();
         _transactionInfo = new WiredTransactionInfo(param1);
         _SafeStr_8460 = new Vector.<int>();
         _loc4_ = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _SafeStr_8460.push(param1.readInteger());
            _loc5_++;
         }
         _SafeStr_8662 = new _SafeCls_481();
         _SafeStr_8739 = new _SafeCls_481();
         _loc4_ = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = ChestItemType.readFromMessage(param1);
            _loc3_ = param1.readInteger();
            _SafeStr_8662.add(_loc2_,_loc3_);
            _loc5_++;
         }
         _loc4_ = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = ChestItemType.readFromMessage(param1);
            _loc3_ = param1.readInteger();
            _SafeStr_8739.add(_loc2_,_loc3_);
            _loc5_++;
         }
         _SafeStr_10134 = param1.readBoolean();
      }
      
      public function get transactionInfo() : WiredTransactionInfo
      {
         return _transactionInfo;
      }
      
      public function get chestIds() : Vector.<int>
      {
         return _SafeStr_8460;
      }
      
      public function get depositedFurnis() : _SafeCls_481
      {
         return _SafeStr_8662;
      }
      
      public function get withdrawnFurnis() : _SafeCls_481
      {
         return _SafeStr_8739;
      }
      
      public function get isIncompleteData() : Boolean
      {
         return _SafeStr_10134;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_8460 = "_-U1K"
 * @identifier _SafeStr_8662 = "_-W2f"
 * @identifier _SafeStr_8739 = "_-Ni"
 * @identifier _SafeStr_10134 = "_-IO"
 */
