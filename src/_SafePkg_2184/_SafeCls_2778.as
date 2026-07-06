package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2778 implements IMessageParser
   {
      
      private var _SafeStr_7517:String = null;
      
      private var _SafeStr_8099:String = null;
      
      private var _SafeStr_7601:String = null;
      
      private var _SafeStr_7911:String = null;
      
      public function _SafeCls_2778()
      {
         super();
      }
      
      public function get floorType() : String
      {
         return _SafeStr_7517;
      }
      
      public function get wallType() : String
      {
         return _SafeStr_8099;
      }
      
      public function get landscapeType() : String
      {
         return _SafeStr_7601;
      }
      
      public function get animatedLandscapeType() : String
      {
         return _SafeStr_7911;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7517 = null;
         _SafeStr_8099 = null;
         _SafeStr_7601 = null;
         _SafeStr_7911 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:String = param1.readString();
         var _loc2_:String = param1.readString();
         switch(_loc3_)
         {
            case "floor":
               _SafeStr_7517 = _loc2_;
               break;
            case "wallpaper":
               _SafeStr_8099 = _loc2_;
               break;
            case "landscape":
               _SafeStr_7601 = _loc2_;
               break;
            case "landscapeanim":
               _SafeStr_7911 = _loc2_;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2778 = "_-l1f"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7517 = "_-110"
 * @identifier _SafeStr_7601 = "_-d1"
 * @identifier _SafeStr_7911 = "_-LC"
 * @identifier _SafeStr_8099 = "_-Pm"
 */
