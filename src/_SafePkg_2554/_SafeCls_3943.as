package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3943
   {
      
      private var _SafeStr_8605:int;
      
      private var _SafeStr_8335:int;
      
      private var _color:String;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8479:int;
      
      private var _SafeStr_7217:Array;
      
      public function _SafeCls_3943(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _SafeStr_8605 = param1.readInteger();
         _SafeStr_8335 = param1.readInteger();
         _color = param1.readString();
         _SafeStr_8796 = param1.readInteger();
         _SafeStr_7217 = [];
         _SafeStr_8479 = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_8479)
         {
            _SafeStr_7217.push(param1.readInteger());
            _SafeStr_7217.push(param1.readInteger());
            _SafeStr_7217.push(param1.readInteger());
            _loc2_++;
         }
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get paletteId() : int
      {
         return _SafeStr_8335;
      }
      
      public function get color() : String
      {
         return _color;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_8796;
      }
      
      public function get figureString() : String
      {
         var _loc2_:String = typeId + " " + paletteId + " " + color;
         _loc2_ += " " + customPartCount;
         for each(var _loc1_ in customParts)
         {
            _loc2_ += " " + _loc1_;
         }
         return _loc2_;
      }
      
      public function get customParts() : Array
      {
         return _SafeStr_7217;
      }
      
      public function get customPartCount() : int
      {
         return _SafeStr_8479;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_7217 = "_-U1l"
 * @identifier _SafeStr_8335 = "_-37"
 * @identifier _SafeStr_8479 = "_-M2M"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_8796 = "_-O10"
 */
