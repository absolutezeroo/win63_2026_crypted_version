package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3376 implements IMessageComposer
   {
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_6295:int;
      
      private var _SafeStr_6455:int;
      
      private var _width:int;
      
      private var _length:int;
      
      private var _SafeStr_9003:Boolean;
      
      private var _SafeStr_10021:Boolean;
      
      private var _SafeStr_8861:Boolean;
      
      public function _SafeCls_3376(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Boolean, param7:Boolean, param8:Boolean)
      {
         super();
         _SafeStr_6628 = param1;
         _SafeStr_6295 = param2;
         _SafeStr_6455 = param3;
         _width = param4;
         _length = param5;
         _SafeStr_9003 = param6;
         _SafeStr_10021 = param7;
         _SafeStr_8861 = param8;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6628,_SafeStr_6295,_SafeStr_6455,_width,_length,_SafeStr_9003,_SafeStr_10021,_SafeStr_8861];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3376 = "_-hX"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_6295 = "_-I5"
 * @identifier _SafeStr_6455 = "_-62F"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_8861 = "_-Pu"
 * @identifier _SafeStr_9003 = "_-lH"
 * @identifier _SafeStr_10021 = "_-xw"
 */
