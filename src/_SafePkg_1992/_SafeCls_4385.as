package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4385
   {
      
      private var _SafeStr_7149:String;
      
      private var _SafeStr_9215:int;
      
      private var _SafeStr_9326:String;
      
      private var _msg:String;
      
      private var _SafeStr_8808:Boolean;
      
      public function _SafeCls_4385(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7149 = param1.readString();
         _SafeStr_9215 = param1.readInteger();
         _SafeStr_9326 = param1.readString();
         _msg = param1.readString();
         _SafeStr_8808 = param1.readBoolean();
      }
      
      public function get timeStamp() : String
      {
         return _SafeStr_7149;
      }
      
      public function get chatterId() : int
      {
         return _SafeStr_9215;
      }
      
      public function get chatterName() : String
      {
         return _SafeStr_9326;
      }
      
      public function get msg() : String
      {
         return _msg;
      }
      
      public function get hasHighlighting() : Boolean
      {
         return _SafeStr_8808;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4385 = "_-BZ"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_7149 = "_-s1b"
 * @identifier _SafeStr_8808 = "_-v1a"
 * @identifier _SafeStr_9215 = "_-f1h"
 * @identifier _SafeStr_9326 = "_-V1o"
 */
