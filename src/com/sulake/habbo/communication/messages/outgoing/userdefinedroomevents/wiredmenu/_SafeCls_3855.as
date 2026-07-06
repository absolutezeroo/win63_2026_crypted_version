package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3855 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_10898:int = 0;
      
      public static const _SafeStr_11597:int = 1;
      
      public static const _SafeStr_11503:int = 2;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3855(param1:int, param2:int, param3:String, param4:int, param5:int)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3);
         _SafeStr_4642.push(param4);
         _SafeStr_4642.push(param5);
      }
      
      public function getMessageArray() : Array
      {
         return this._SafeStr_4642;
      }
      
      public function dispose() : void
      {
         this._SafeStr_4642 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3855 = "_-R2W"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_10898 = "_-U2w"
 * @identifier _SafeStr_11503 = "_-V5"
 * @identifier _SafeStr_11597 = "_-H2l"
 */
