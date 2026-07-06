package com.sulake.core.window.services
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1954;
   import flash.display.DisplayObject;
   
   public class ServiceManager implements IInternalWindowServices, _SafeCls_47
   {
      
      private var _SafeStr_10281:uint;
      
      private var _SafeStr_4667:DisplayObject;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5852:_SafeCls_1954;
      
      private var _SafeStr_6706:IMouseDraggingService;
      
      private var _SafeStr_6642:IMouseScalingService;
      
      private var _SafeStr_6759:IMouseListenerService;
      
      private var _SafeStr_6613:_SafeCls_4025;
      
      private var _SafeStr_6768:IToolTipAgentService;
      
      private var _SafeStr_6827:_SafeCls_4071;
      
      public function ServiceManager(param1:_SafeCls_1954, param2:DisplayObject)
      {
         super();
         _SafeStr_10281 = 0;
         _SafeStr_4667 = param2;
         _SafeStr_5852 = param1;
         _SafeStr_6706 = new WindowMouseDragger(param2);
         _SafeStr_6642 = new WindowMouseScaler(param2);
         _SafeStr_6759 = new WindowMouseListener(param2);
         _SafeStr_6613 = new FocusManager(param2);
         _SafeStr_6768 = new WindowToolTipAgent(param2);
         _SafeStr_6827 = new GestureAgentService();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6706 != null)
         {
            _SafeStr_6706.dispose();
            _SafeStr_6706 = null;
         }
         if(_SafeStr_6642 != null)
         {
            _SafeStr_6642.dispose();
            _SafeStr_6642 = null;
         }
         if(_SafeStr_6759 != null)
         {
            _SafeStr_6759.dispose();
            _SafeStr_6759 = null;
         }
         if(_SafeStr_6613 != null)
         {
            _SafeStr_6613.dispose();
            _SafeStr_6613 = null;
         }
         if(_SafeStr_6768 != null)
         {
            _SafeStr_6768.dispose();
            _SafeStr_6768 = null;
         }
         if(_SafeStr_6827 != null)
         {
            _SafeStr_6827.dispose();
            _SafeStr_6827 = null;
         }
         _SafeStr_4667 = null;
         _SafeStr_5852 = null;
         _disposed = true;
      }
      
      public function getMouseDraggingService() : IMouseDraggingService
      {
         return _SafeStr_6706;
      }
      
      public function getMouseScalingService() : IMouseScalingService
      {
         return _SafeStr_6642;
      }
      
      public function getMouseListenerService() : IMouseListenerService
      {
         return _SafeStr_6759;
      }
      
      public function getFocusManagerService() : _SafeCls_4025
      {
         return _SafeStr_6613;
      }
      
      public function getToolTipAgentService() : IToolTipAgentService
      {
         return _SafeStr_6768;
      }
      
      public function getGestureAgentService() : _SafeCls_4071
      {
         return _SafeStr_6827;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_4025 = "_-x1c"
 * @identifier _SafeCls_4071 = "_-H2c"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_5852 = "_-52O"
 * @identifier _SafeStr_6613 = "_-m1X"
 * @identifier _SafeStr_6642 = "_-oA"
 * @identifier _SafeStr_6706 = "_-51b"
 * @identifier _SafeStr_6759 = "_-gx"
 * @identifier _SafeStr_6768 = "_-s1D"
 * @identifier _SafeStr_6827 = "_-915"
 * @identifier _SafeStr_10281 = "_-l11"
 */
