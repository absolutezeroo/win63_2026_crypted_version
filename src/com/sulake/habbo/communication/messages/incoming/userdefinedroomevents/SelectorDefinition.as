package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SelectorDefinition extends _SafeCls_2448
   {
      
      private var _SafeStr_8011:Boolean;
      
      private var _SafeStr_8215:Boolean;
      
      public function SelectorDefinition(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_8011 = param1.readBoolean();
         _SafeStr_8215 = param1.readBoolean();
      }
      
      public function set isFilter(param1:Boolean) : void
      {
         _SafeStr_8011 = param1;
      }
      
      public function set isInvert(param1:Boolean) : void
      {
         _SafeStr_8215 = param1;
      }
      
      public function get isFilter() : Boolean
      {
         return _SafeStr_8011;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_8215;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_8011 = "_-ht"
 * @identifier _SafeStr_8215 = "_-Va"
 */
