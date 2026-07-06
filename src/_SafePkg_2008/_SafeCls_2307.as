package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2307
   {
      
      private var _SafeStr_7847:int;
      
      private var _SafeStr_4726:int;
      
      private var _SafeStr_8500:int;
      
      public function _SafeCls_2307(param1:IMessageDataWrapper, param2:int = 0, param3:int = 0)
      {
         super();
         _SafeStr_7847 = param2;
         _SafeStr_4726 = param3;
         if(param1 != null)
         {
            _SafeStr_7847 = param1.readInteger();
            _SafeStr_4726 = param1.readInteger();
            _SafeStr_8500 = param1.readInteger();
         }
      }
      
      public function get goalId() : int
      {
         return _SafeStr_7847;
      }
      
      public function get pageIndex() : int
      {
         return _SafeStr_4726;
      }
      
      public function get pageCount() : int
      {
         return _SafeStr_8500;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2307 = "_-G2W"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4726 = "_-Qy"
 * @identifier _SafeStr_7847 = "_-Dh"
 * @identifier _SafeStr_8500 = "_-71m"
 */
