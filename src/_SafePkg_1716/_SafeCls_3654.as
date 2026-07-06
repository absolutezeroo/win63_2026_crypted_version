package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3654
   {
      
      private var _offerId:int;
      
      private var _SafeStr_8483:Boolean;
      
      private var _SafeStr_8958:Boolean;
      
      private var _SafeStr_9772:int;
      
      public function _SafeCls_3654(param1:IMessageDataWrapper)
      {
         super();
         _offerId = param1.readInteger();
         _SafeStr_8483 = param1.readBoolean();
         _SafeStr_9772 = param1.readInteger();
         _SafeStr_8958 = param1.readBoolean();
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get isVip() : Boolean
      {
         return _SafeStr_8483;
      }
      
      public function get isSelectable() : Boolean
      {
         return _SafeStr_8958;
      }
      
      public function get daysRequired() : int
      {
         return _SafeStr_9772;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3654 = "_-yk"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_8483 = "_-H2n"
 * @identifier _SafeStr_8958 = "_-51h"
 * @identifier _SafeStr_9772 = "_-eL"
 */
