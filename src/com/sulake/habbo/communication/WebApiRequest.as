package com.sulake.habbo.communication
{
   public class WebApiRequest extends ApiRequest
   {
      
      private var _SafeStr_9004:Boolean;
      
      public function WebApiRequest(param1:String, param2:String, param3:Boolean = true)
      {
         _SafeStr_9004 = param3;
         super(param2,param1);
      }
      
      public function get requiresSession() : Boolean
      {
         return _SafeStr_9004;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9004 = "_-Eh"
 */
