package com.sulake.core.runtime
{
   public class ComponentDependency
   {
      
      private var _SafeStr_7608:IID;
      
      private var _SafeStr_9698:Function;
      
      private var _SafeStr_9470:Boolean;
      
      private var _eventListeners:Array;
      
      public function ComponentDependency(param1:IID, param2:Function, param3:Boolean = true, param4:Array = null)
      {
         super();
         _SafeStr_7608 = param1;
         _SafeStr_9698 = param2;
         _SafeStr_9470 = param3;
         _eventListeners = param4;
      }
      
      internal function get identifier() : IID
      {
         return _SafeStr_7608;
      }
      
      internal function get dependencySetter() : Function
      {
         return _SafeStr_9698;
      }
      
      internal function get isRequired() : Boolean
      {
         return _SafeStr_9470;
      }
      
      internal function get eventListeners() : Array
      {
         return _eventListeners;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7608 = "_-626"
 * @identifier _SafeStr_9470 = "_-H6"
 * @identifier _SafeStr_9698 = "_-321"
 */
