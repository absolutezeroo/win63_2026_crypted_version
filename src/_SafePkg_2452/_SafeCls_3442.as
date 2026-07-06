package _SafePkg_2452
{
   import _SafePkg_1710._SafeCls_3393;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3442 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_8443:Array;
      
      public function _SafeCls_3442()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _SafeStr_6722 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_8443.push(new _SafeCls_3393(param1));
            _loc2_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8443 = [];
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get controllers() : Array
      {
         return _SafeStr_8443;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3393 = "_-u1q"
 * @identifier _SafeCls_3442 = "_-h1Y"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8443 = "_-L5"
 */
