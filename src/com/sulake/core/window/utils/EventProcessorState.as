package com.sulake.core.window.utils
{
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.graphics._SafeCls_2170;
   
   public class EventProcessorState
   {
      
      public var renderer:_SafeCls_2170;
      
      public var desktop:_SafeCls_1829;
      
      public var _SafeStr_7756:_SafeCls_1728;
      
      public var lastClickTarget:_SafeCls_1728;
      
      public var lastMouseDownTarget:_SafeCls_1728;
      
      public var _SafeStr_9081:_SafeCls_1728;
      
      public var eventTrackers:Vector.<IInputEventTracker>;
      
      public function EventProcessorState(param1:_SafeCls_2170, param2:_SafeCls_1829, param3:_SafeCls_1728, param4:_SafeCls_1728, param5:_SafeCls_1728, param6:_SafeCls_1728, param7:Vector.<IInputEventTracker>)
      {
         super();
         this.renderer = param1;
         this.desktop = param2;
         this._SafeStr_7756 = param3;
         this.lastClickTarget = param4;
         this.lastMouseDownTarget = param5;
         this._SafeStr_9081 = param6;
         this.eventTrackers = param7;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_2170 = "_-B2p"
 * @identifier _SafeStr_7756 = "_-216"
 * @identifier _SafeStr_9081 = "_-R2"
 */
