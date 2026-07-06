package com.sulake.core.window.services
{
   import com.sulake.core.window.components._SafeCls_1769;
   import com.sulake.core.window.utils.*;
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.FocusEvent;
   
   public class FocusManager implements _SafeCls_4025
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4901:Stage;
      
      private var _SafeStr_4642:Vector.<_SafeCls_1769> = new Vector.<_SafeCls_1769>();
      
      public function FocusManager(param1:DisplayObject)
      {
         _SafeStr_4901 = param1.stage;
         _SafeStr_4901.addEventListener("activate",onActivateEvent);
         _SafeStr_4901.addEventListener("focusOut",onFocusEvent);
         _SafeStr_4901.addEventListener("keyFocusChange",onFocusEvent);
         _SafeStr_4901.addEventListener("mouseFocusChange",onFocusEvent);
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4901.removeEventListener("activate",onActivateEvent);
            _SafeStr_4901.removeEventListener("focusOut",onFocusEvent);
            _SafeStr_4901.removeEventListener("keyFocusChange",onFocusEvent);
            _SafeStr_4901.removeEventListener("mouseFocusChange",onFocusEvent);
            _SafeStr_4901 = null;
            _disposed = true;
            _SafeStr_4642 = null;
         }
      }
      
      public function registerFocusWindow(param1:_SafeCls_1769) : void
      {
         if(param1 != null)
         {
            if(_SafeStr_4642.indexOf(param1) == -1)
            {
               _SafeStr_4642.push(param1);
               if(_SafeStr_4901.focus == null)
               {
                  param1.focus();
               }
            }
         }
      }
      
      public function removeFocusWindow(param1:_SafeCls_1769) : void
      {
         var _loc2_:int = 0;
         if(param1 != null)
         {
            _loc2_ = _SafeStr_4642.indexOf(param1);
            if(_loc2_ > -1)
            {
               _SafeStr_4642.splice(_loc2_,1);
            }
         }
         if(_SafeStr_4901.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
      
      private function resolveNextFocusTarget() : _SafeCls_1769
      {
         var _loc1_:_SafeCls_1769 = null;
         var _loc2_:uint = _SafeStr_4642.length;
         while(_loc2_-- != 0)
         {
            _loc1_ = _SafeStr_4642[_loc2_] as _SafeCls_1769;
            if(!_loc1_.disposed)
            {
               _loc1_.focus();
               break;
            }
            _SafeStr_4642.splice(_loc2_,1);
         }
         return _loc1_;
      }
      
      private function onActivateEvent(param1:Event) : void
      {
         if(_SafeStr_4901.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
      
      private function onFocusEvent(param1:FocusEvent) : void
      {
         if(_SafeStr_4901.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1769 = "_-k1X"
 * @identifier _SafeCls_4025 = "_-x1c"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_4901 = "_-L1T"
 */
