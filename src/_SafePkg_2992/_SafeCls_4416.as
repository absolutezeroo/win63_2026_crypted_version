package _SafePkg_2992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4416
   {
      
      private var _SafeStr_8575:int;
      
      private var _SafeStr_8800:String;
      
      private var _extraParams:String;
      
      private var _amount:int;
      
      public function _SafeCls_4416(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8575 = param1.readShort();
         _SafeStr_8800 = param1.readString();
         _extraParams = param1.readString();
         _amount = param1.readInteger();
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_8575;
      }
      
      public function get rewardTypeId() : String
      {
         return _SafeStr_8800;
      }
      
      public function get extraParams() : String
      {
         return _extraParams;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4416 = "_-Gt"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_8575 = "_-92u"
 * @identifier _SafeStr_8800 = "_-K2l"
 */
