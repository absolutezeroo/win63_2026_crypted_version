package _SafePkg_1735
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4077
   {
      
      private var _SafeStr_8023:int;
      
      private var _SafeStr_7363:Array;
      
      public function _SafeCls_4077(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_8023 = param1.readInteger();
         _SafeStr_7363 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7363.push(param1.readInteger());
            _loc3_++;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_8023 = -1;
         _SafeStr_7363 = [];
      }
      
      public function get chance() : int
      {
         return _SafeStr_8023;
      }
      
      public function get breeds() : Array
      {
         return _SafeStr_7363;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4077 = "_-eV"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafeStr_7363 = "_-iQ"
 * @identifier _SafeStr_8023 = "_-hU"
 */
