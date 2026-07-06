package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4204
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_6611:int;
      
      private var _SafeStr_8575:int;
      
      private var _SafeStr_8800:String;
      
      private var _extraParams:String;
      
      private var _rewardAmount:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _SafeStr_6648:Boolean;
      
      private var _SafeStr_6961:Boolean;
      
      public function _SafeCls_4204(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readString();
         _SafeStr_6611 = param1.readInteger();
         _SafeStr_8575 = param1.readShort();
         _SafeStr_8800 = param1.readString();
         _extraParams = param1.readString();
         _rewardAmount = param1.readInteger();
         _SafeStr_7937 = param1.readBoolean();
         _SafeStr_6648 = param1.readBoolean();
         _SafeStr_6961 = param1.readBoolean();
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get requiredPoints() : int
      {
         return _SafeStr_6611;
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
      
      public function get rewardAmount() : int
      {
         return _rewardAmount;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get available() : Boolean
      {
         return _SafeStr_6648;
      }
      
      public function get claimed() : Boolean
      {
         return _SafeStr_6961;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4204 = "_-O2R"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6611 = "_-Mb"
 * @identifier _SafeStr_6648 = "_-22P"
 * @identifier _SafeStr_6961 = "_-714"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8575 = "_-92u"
 * @identifier _SafeStr_8800 = "_-K2l"
 */
