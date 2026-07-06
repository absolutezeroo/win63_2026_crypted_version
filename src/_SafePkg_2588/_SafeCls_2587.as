package _SafePkg_2588
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRulesDefinition;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2587 implements IMessageParser
   {
      
      public static const _SafeStr_11161:int = 0;
      
      public static const _SafeStr_11416:int = 1;
      
      public static const _SafeStr_11226:int = 2;
      
      public static const _SafeStr_11423:int = 0;
      
      public static const _SafeStr_10595:int = 1;
      
      private var _SafeStr_7829:int;
      
      private var _SafeStr_6546:int;
      
      private var _SafeStr_6894:TradeRequirementRulesDefinition;
      
      private var _SafeStr_7763:int;
      
      private var _SafeStr_7800:String;
      
      private var _SafeStr_9965:String;
      
      private var _SafeStr_8286:int;
      
      private var _SafeStr_7682:Boolean;
      
      private var _SafeStr_7642:String;
      
      public function _SafeCls_2587()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7829 = 0;
         _SafeStr_6546 = 0;
         _SafeStr_6894 = null;
         _SafeStr_7763 = 0;
         _SafeStr_7800 = null;
         _SafeStr_8286 = 0;
         _SafeStr_7682 = false;
         _SafeStr_7642 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7829 = param1.readInteger();
         _SafeStr_6546 = param1.readShort();
         _SafeStr_6894 = TradeRequirementRulesDefinition.readFromMessage(param1);
         if(_SafeStr_6546 == 0)
         {
            _SafeStr_7763 = param1.readShort();
            _SafeStr_7800 = param1.readString();
            _SafeStr_9965 = param1.readString();
         }
         if(_SafeStr_6546 == 2)
         {
            _SafeStr_8286 = param1.readShort();
            _SafeStr_7682 = param1.readBoolean();
            _SafeStr_7642 = param1.readString();
         }
         return true;
      }
      
      public function get contractId() : int
      {
         return _SafeStr_7829;
      }
      
      public function get contractType() : int
      {
         return _SafeStr_6546;
      }
      
      public function get definition() : TradeRequirementRulesDefinition
      {
         return _SafeStr_6894;
      }
      
      public function get paymentMode() : int
      {
         return _SafeStr_7763;
      }
      
      public function get receiveText() : String
      {
         return _SafeStr_7800;
      }
      
      public function get layoutType() : String
      {
         return _SafeStr_9965;
      }
      
      public function get rewardCategory() : int
      {
         return _SafeStr_8286;
      }
      
      public function get showDialog() : Boolean
      {
         return _SafeStr_7682;
      }
      
      public function get rewardText() : String
      {
         return _SafeStr_7642;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_6546 = "_-S2p"
 * @identifier _SafeStr_6894 = "_-9s"
 * @identifier _SafeStr_7642 = "_-Po"
 * @identifier _SafeStr_7682 = "_-L9"
 * @identifier _SafeStr_7763 = "_-Fx"
 * @identifier _SafeStr_7800 = "_-eN"
 * @identifier _SafeStr_7829 = "_-3Z"
 * @identifier _SafeStr_8286 = "_-JD"
 * @identifier _SafeStr_9965 = "_-yn"
 * @identifier _SafeStr_10595 = "_-D1P"
 * @identifier _SafeStr_11161 = "_-z16"
 * @identifier _SafeStr_11226 = "_-I9"
 * @identifier _SafeStr_11416 = "_-r1Q"
 * @identifier _SafeStr_11423 = "_-hu"
 */
