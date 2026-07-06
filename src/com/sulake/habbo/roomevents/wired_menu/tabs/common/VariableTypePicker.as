package com.sulake.habbo.roomevents.wired_menu.tabs.common
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.InteractiveController;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class VariableTypePicker implements _SafeCls_47, _SafeCls_64
   {
      
      private static var SELECTION_TYPES:* = ["furni","user","global","context"];
      
      private var _disposed:Boolean = false;
      
      private var _container:_SafeCls_1828;
      
      private var _onSelectCallback:Function;
      
      private var _selected:String;
      
      private var _SafeStr_7433:int;
      
      public function VariableTypePicker(param1:_SafeCls_1828, param2:Function)
      {
         var _loc3_:InteractiveController = null;
         super();
         _container = param1;
         _onSelectCallback = param2;
         setMode(SELECTION_TYPES[0],true);
         for each(var _loc4_ in SELECTION_TYPES)
         {
            _loc3_ = InteractiveController(getButton(_loc4_));
            if(_loc3_ != null)
            {
               _loc3_.addEventListener("WME_OUT",maybeCancelEvent);
               _loc3_.addEventListener("WME_UP",maybeCancelEvent);
            }
         }
      }
      
      private function maybeCancelEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_2013 = param1.target as _SafeCls_2013;
         if(_loc2_ != null)
         {
            if(param1.type == "WME_OUT" && _loc2_.id == _SafeStr_7433)
            {
               param1.preventWindowOperation();
            }
            if(param1.type == "WME_UP")
            {
               setMode(getButtonTypeName(_loc2_));
               param1.preventWindowOperation();
            }
         }
      }
      
      private function getButtonTypeName(param1:_SafeCls_2013) : String
      {
         return param1.name.split("_")[1];
      }
      
      private function setMode(param1:String, param2:Boolean = false) : void
      {
         var _loc3_:InteractiveController = null;
         _selected = param1;
         for each(var _loc4_ in SELECTION_TYPES)
         {
            _loc3_ = InteractiveController(getButton(_loc4_));
            if(_loc3_ != null)
            {
               if(_selected != _loc4_)
               {
                  _loc3_.state &= ~0x10;
                  _loc3_.state &= ~4;
               }
            }
         }
         _loc3_ = InteractiveController(getButton(_selected));
         if(_loc3_.id != _SafeStr_7433)
         {
            _SafeStr_7433 = _loc3_.id;
            if(!param2)
            {
               _onSelectCallback(_SafeStr_7433);
            }
         }
      }
      
      public function get selectedType() : int
      {
         return _SafeStr_7433;
      }
      
      public function set selectedType(param1:int) : void
      {
         var _loc2_:_SafeCls_2013 = null;
         for each(var _loc3_ in SELECTION_TYPES)
         {
            _loc2_ = getButton(_loc3_);
            if(_loc2_ != null)
            {
               if(_loc2_.id == param1)
               {
                  setMode(getButtonTypeName(_loc2_),true);
               }
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:InteractiveController = null;
         if(_container)
         {
            for each(var _loc3_ in SELECTION_TYPES)
            {
               _loc2_ = InteractiveController(getButton(_loc3_));
               if(_loc2_ != null)
               {
                  if(_selected == _loc3_ && (_loc2_.state & 0x10) == 0)
                  {
                     _loc2_.state |= 16;
                  }
               }
            }
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _container = null;
         _onSelectCallback = null;
         _selected = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function getButton(param1:String) : _SafeCls_2013
      {
         return _container.findChildByName("type_" + param1 + "_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeStr_7433 = "_-Vb"
 */
