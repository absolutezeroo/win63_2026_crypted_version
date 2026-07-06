package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3241
   {
      
      public static const _SafeStr_4589:int = 0;
      
      public static const _SafeStr_10428:int = 1;
      
      private var _SafeStr_9434:int;
      
      private var _SafeStr_5572:String;
      
      private var _SafeStr_6120:int;
      
      public function _SafeCls_3241(param1:int, param2:String = "", param3:int = 0)
      {
         super();
         _SafeStr_9434 = param1;
         _SafeStr_5572 = param2;
         _SafeStr_6120 = param3;
      }
      
      public static function parse(param1:IMessageDataWrapper) : _SafeCls_3241
      {
         var _loc2_:int = param1.readInteger();
         switch(_loc2_)
         {
            case 0:
               return new _SafeCls_3241(0,param1.readString(),0);
            case 1:
               return new _SafeCls_3241(1,"",param1.readInteger());
            default:
               return new _SafeCls_3241(0,"",0);
         }
      }
      
      public function get messageType() : int
      {
         return _SafeStr_9434;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5572;
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3241 = "_-01Z"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_6120 = "_-75"
 * @identifier _SafeStr_9434 = "_-pd"
 * @identifier _SafeStr_10428 = "_-A7"
 */
