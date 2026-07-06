package _SafePkg_4149
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class CreateSnowballEventData extends SnowWarGameEventData
   {
      
      private var _SafeStr_9583:int;
      
      private var _SafeStr_9121:int;
      
      private var _SafeStr_5951:int;
      
      private var _SafeStr_6068:int;
      
      private var _SafeStr_4807:int;
      
      public function CreateSnowballEventData(param1:int)
      {
         super(param1);
      }
      
      public function get snowBallGameObjectId() : int
      {
         return _SafeStr_9583;
      }
      
      public function get humanGameObjectId() : int
      {
         return _SafeStr_9121;
      }
      
      public function get targetX() : int
      {
         return _SafeStr_5951;
      }
      
      public function get targetY() : int
      {
         return _SafeStr_6068;
      }
      
      public function get trajectory() : int
      {
         return _SafeStr_4807;
      }
      
      override public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_9583 = param1.readInteger();
         _SafeStr_9121 = param1.readInteger();
         _SafeStr_5951 = param1.readInteger();
         _SafeStr_6068 = param1.readInteger();
         _SafeStr_4807 = param1.readInteger();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_4807 = "_-L1x"
 * @identifier _SafeStr_5951 = "_-B1f"
 * @identifier _SafeStr_6068 = "_-12J"
 * @identifier _SafeStr_9121 = "_-NC"
 * @identifier _SafeStr_9583 = "_-C2y"
 */
