package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3811 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_9609:Boolean;
      
      private var _SafeStr_8149:int;
      
      private var _SafeStr_7811:int;
      
      public function _SafeCls_3811()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get isExpired() : Boolean
      {
         return _SafeStr_9609;
      }
      
      public function get pickerId() : int
      {
         return _SafeStr_8149;
      }
      
      public function get delay() : int
      {
         return _SafeStr_7811;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = 0;
         _SafeStr_7811 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4872 = int(param1.readString());
         _SafeStr_9609 = param1.readBoolean();
         _SafeStr_8149 = param1.readInteger();
         _SafeStr_7811 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3811 = "_-Fj"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7811 = "_-zF"
 * @identifier _SafeStr_8149 = "_-aS"
 * @identifier _SafeStr_9609 = "_-J2u"
 */
