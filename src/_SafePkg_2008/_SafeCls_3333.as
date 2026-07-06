package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3333
   {
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_9509:String;
      
      private var _SafeStr_5208:Boolean;
      
      public function _SafeCls_3333(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7619 = param1.readInteger();
         _SafeStr_9509 = param1.readString();
         _SafeStr_5208 = param1.readBoolean();
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get categoryName() : String
      {
         return _SafeStr_9509;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3333 = "_-G2F"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_9509 = "_-l1k"
 */
