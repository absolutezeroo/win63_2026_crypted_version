package com.sulake.habbo.roomevents.wired_setup.uibuilder
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SpacerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   
   public interface _SafeCls_2790 extends _SafeCls_47
   {
      
      function get window() : _SafeCls_1728;
      
      function resizeToWidth(param1:int) : void;
      
      function hasStaticWidth() : Boolean;
      
      function get staticWidth() : int;
      
      function alignRight() : WiredUIPreset;
      
      function alignCenter() : WiredUIPreset;
      
      function staticHeight(param1:int) : WiredUIPreset;
      
      function floatVertically() : WiredUIPreset;
      
      function wrapWindow(param1:_SafeCls_1728, param2:Boolean = false) : WiredUIPreset;
      
      function noDisable() : WiredUIPreset;
      
      function halfBlend() : WiredUIPreset;
      
      function set disabled(param1:Boolean) : void;
      
      function updateDisabledState() : void;
      
      function get disabled() : Boolean;
      
      function set visible(param1:Boolean) : void;
      
      function get visible() : Boolean;
      
      function set blendSpacer(param1:SpacerPreset) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2790 = "_-w1O"
 */
