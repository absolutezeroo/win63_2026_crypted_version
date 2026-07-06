package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3411 implements IMessageComposer
   {
      
      private var _presetNumber:int;
      
      private var _SafeStr_9920:int;
      
      private var _SafeStr_10071:String;
      
      private var _SafeStr_9558:int;
      
      private var _SafeStr_9160:Boolean;
      
      private var _SafeStr_4841:int;
      
      public function _SafeCls_3411(param1:int, param2:int, param3:String, param4:int, param5:Boolean, param6:int)
      {
         super();
         _presetNumber = param1;
         _SafeStr_9920 = param2;
         _SafeStr_10071 = param3;
         _SafeStr_9558 = param4;
         _SafeStr_9160 = param5;
         _SafeStr_4841 = param6;
      }
      
      public function getMessageArray() : Array
      {
         return [_presetNumber,_SafeStr_9920,_SafeStr_10071,_SafeStr_9558,_SafeStr_9160,false,_SafeStr_4841];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3411 = "_-bx"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9160 = "_-wt"
 * @identifier _SafeStr_9558 = "_-bd"
 * @identifier _SafeStr_9920 = "_-Ls"
 * @identifier _SafeStr_10071 = "_-t1C"
 */
