package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3155 extends _SafeCls_2448
   {
      
      private var _quantifierCode:int;
      
      private var _SafeStr_9799:int;
      
      private var _SafeStr_8215:Boolean;
      
      public function _SafeCls_3155(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _quantifierCode = param1.readInteger();
      }
      
      override protected function readTypeSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_9799 = param1.readByte();
         _SafeStr_8215 = param1.readBoolean();
      }
      
      public function get quantifierCode() : int
      {
         return _quantifierCode;
      }
      
      public function set quantifierCode(param1:int) : void
      {
         _quantifierCode = param1;
      }
      
      public function get quantifierType() : int
      {
         return _SafeStr_9799;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_8215;
      }
      
      override public function get usingCustomInputSources() : Boolean
      {
         return super.usingCustomInputSources || quantifierCode != 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_3155 = "_-ss"
 * @identifier _SafeStr_8215 = "_-Va"
 * @identifier _SafeStr_9799 = "_-Q2k"
 */
