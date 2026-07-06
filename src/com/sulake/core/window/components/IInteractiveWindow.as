package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1728;
   
   public interface IInteractiveWindow extends _SafeCls_1728
   {
      
      function set toolTipCaption(param1:String) : void;
      
      function get toolTipCaption() : String;
      
      function set toolTipDelay(param1:uint) : void;
      
      function get toolTipDelay() : uint;
      
      function set toolTipIsDynamic(param1:Boolean) : void;
      
      function get toolTipIsDynamic() : Boolean;
      
      function get interactiveCursorDisabled() : Boolean;
      
      function set interactiveCursorDisabled(param1:Boolean) : void;
      
      function showToolTip(param1:IToolTipWindow) : void;
      
      function hideToolTip() : void;
      
      function setMouseCursorForState(param1:uint, param2:uint) : uint;
      
      function getMouseCursorByState(param1:uint) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
