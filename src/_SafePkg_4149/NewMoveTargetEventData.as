package _SafePkg_4149
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class NewMoveTargetEventData extends SnowWarGameEventData
   {
      
      private var _SafeStr_9121:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      public function NewMoveTargetEventData(param1:int)
      {
         super(param1);
      }
      
      public function get humanGameObjectId() : int
      {
         return _SafeStr_9121;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      override public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_9121 = param1.readInteger();
         _SafeStr_4555 = param1.readInteger();
         _SafeStr_4557 = param1.readInteger();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_9121 = "_-NC"
 */
