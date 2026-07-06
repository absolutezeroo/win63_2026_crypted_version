package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3412 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8829:int;
      
      private var _SafeStr_9538:Boolean;
      
      public function _SafeCls_3412(param1:int, param2:int, param3:Boolean = false)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_8829 = param2;
         _SafeStr_9538 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc1_:int = 0;
         switch(_SafeStr_8829 - 10)
         {
            case 0:
               _loc1_ = 2;
               break;
            case 10:
               _loc1_ = 1;
               break;
            default:
               return [];
         }
         return [_loc1_,_SafeStr_4841,_SafeStr_9538];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3412 = "_-1u"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_8829 = "_-r1z"
 * @identifier _SafeStr_9538 = "_-SG"
 */
