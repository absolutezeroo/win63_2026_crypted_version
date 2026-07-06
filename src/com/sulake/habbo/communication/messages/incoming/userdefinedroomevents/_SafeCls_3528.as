package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3528 extends _SafeCls_2448
   {
      
      private var _delayInPulses:int;
      
      public function _SafeCls_3528(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _delayInPulses = param1.readInteger();
      }
      
      public function get delayInPulses() : int
      {
         return _delayInPulses;
      }
      
      public function set delayInPulses(param1:int) : void
      {
         _delayInPulses = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_3528 = "_-B2N"
 */
