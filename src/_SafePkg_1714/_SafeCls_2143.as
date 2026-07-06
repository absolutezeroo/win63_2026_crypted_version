package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2143 implements IMessageParser
   {
      
      private var _SafeStr_7981:int;
      
      private var _SafeStr_9725:int;
      
      private var _SafeStr_9471:int;
      
      private var _SafeStr_8136:int;
      
      public function _SafeCls_2143()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7981 = param1.readInteger();
         _SafeStr_9725 = param1.readInteger();
         _SafeStr_9471 = param1.readInteger();
         if(param1.bytesAvailable)
         {
            _SafeStr_8136 = param1.readInteger();
         }
         else
         {
            _SafeStr_8136 = _SafeStr_7981;
         }
         return true;
      }
      
      public function get secondsLeft() : int
      {
         return _SafeStr_7981;
      }
      
      public function get furniLimit() : int
      {
         return _SafeStr_9725;
      }
      
      public function get maxFurniLimit() : int
      {
         return _SafeStr_9471;
      }
      
      public function get secondsLeftWithGrace() : int
      {
         return _SafeStr_8136;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2143 = "_-u5"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_7981 = "_-4u"
 * @identifier _SafeStr_8136 = "_-v1H"
 * @identifier _SafeStr_9471 = "_-V1y"
 * @identifier _SafeStr_9725 = "_-m10"
 */
