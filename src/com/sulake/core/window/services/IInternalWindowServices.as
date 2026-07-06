package com.sulake.core.window.services
{
   public interface IInternalWindowServices
   {
      
      function getMouseDraggingService() : IMouseDraggingService;
      
      function getMouseScalingService() : IMouseScalingService;
      
      function getMouseListenerService() : IMouseListenerService;
      
      function getFocusManagerService() : _SafeCls_4025;
      
      function getToolTipAgentService() : IToolTipAgentService;
      
      function getGestureAgentService() : _SafeCls_4071;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4025 = "_-x1c"
 * @identifier _SafeCls_4071 = "_-H2c"
 */
