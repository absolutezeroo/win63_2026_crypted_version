package com.sulake.core.runtime
{
   [SecureSWF(rename="true")]
   internal class _SafeCls_251 implements _SafeCls_47
   {
      
      private var _SafeStr_7608:IID;
      
      private var _SafeStr_5769:Boolean;
      
      private var _receivers:Vector.<Function>;
      
      public function _SafeCls_251(param1:IID)
      {
         super();
         _SafeStr_7608 = param1;
         _receivers = new Vector.<Function>();
         _SafeStr_5769 = false;
      }
      
      public function get identifier() : IID
      {
         return _SafeStr_7608;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get receivers() : Vector.<Function>
      {
         return _receivers;
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            _SafeStr_5769 = true;
            _SafeStr_7608 = null;
            while(_receivers.length > 0)
            {
               _receivers.pop();
            }
            _receivers = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_251 = "_-Z1i"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7608 = "_-626"
 */
