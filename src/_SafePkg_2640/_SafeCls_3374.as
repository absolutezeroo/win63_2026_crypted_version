package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3374 implements _SafeCls_47
   {
      
      public static var _SafeStr_10179:int = 0;
      
      public static var _SafeStr_10358:int = 1;
      
      private var _SafeStr_8203:int;
      
      private var _SafeStr_8046:Number;
      
      private var _SafeStr_7744:int;
      
      private var _SafeStr_4846:int;
      
      private var _amount:int;
      
      private var _SafeStr_7395:Vector.<WiredTransactionInfo>;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3374(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _SafeStr_8203 = param1.readInteger();
         _SafeStr_8046 = param1.readLong();
         _SafeStr_7744 = param1.readInteger();
         _SafeStr_4846 = param1.readInteger();
         _amount = param1.readInteger();
         _SafeStr_7395 = new Vector.<WiredTransactionInfo>();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7395.push(new WiredTransactionInfo(param1));
            _loc2_++;
         }
      }
      
      public function get logListType() : int
      {
         return _SafeStr_8203;
      }
      
      public function get logListId() : int
      {
         return _SafeStr_8046;
      }
      
      public function get totalLogs() : int
      {
         return _SafeStr_7744;
      }
      
      public function get currentPage() : int
      {
         return _SafeStr_4846;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get logs() : Vector.<WiredTransactionInfo>
      {
         return _SafeStr_7395;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_8203 = 0;
         _SafeStr_8046 = 0;
         _SafeStr_7744 = 0;
         _SafeStr_4846 = 0;
         _amount = 0;
         _SafeStr_7395 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3374 = "_-c1v"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_7395 = "_-z1b"
 * @identifier _SafeStr_7744 = "_-Ie"
 * @identifier _SafeStr_8046 = "_-o1m"
 * @identifier _SafeStr_8203 = "_-r5"
 * @identifier _SafeStr_10179 = "_-CH"
 * @identifier _SafeStr_10358 = "_-12m"
 */
