package _SafePkg_2678
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3375
   {
      
      private var _SafeStr_9089:int;
      
      private var _SafeStr_9011:int;
      
      private var _SafeStr_5343:Vector.<_SafeCls_4275>;
      
      public function _SafeCls_3375(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _SafeStr_9089 = param1.readInteger();
         _SafeStr_9011 = param1.readInteger();
         _SafeStr_5343 = new Vector.<_SafeCls_4275>(0);
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_5343.push(new _SafeCls_4275(param1));
            _loc2_++;
         }
      }
      
      public function get dayIndex() : int
      {
         return _SafeStr_9089;
      }
      
      public function get stepIndex() : int
      {
         return _SafeStr_9011;
      }
      
      public function get options() : Vector.<_SafeCls_4275>
      {
         return _SafeStr_5343;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3375 = "_-y1d"
 * @identifier _SafeCls_4275 = "_-z1e"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_9011 = "_-Q1J"
 * @identifier _SafeStr_9089 = "_-KD"
 */
