package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NewVariablePickerHelper
   {
      
      private static var MAX_HISTORY:int = 20;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_6630:_SafeCls_481;
      
      private var _windowTemplates:_SafeCls_481;
      
      private var _SafeStr_6639:_SafeCls_481;
      
      public function NewVariablePickerHelper(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_6639 = new _SafeCls_481();
         _windowTemplates = new _SafeCls_481();
         _SafeStr_6630 = new _SafeCls_481();
      }
      
      public function addToHistory(param1:WiredVariable) : void
      {
         var _loc3_:int = param1.variableTarget;
         var _loc5_:String = param1.variableId;
         var _loc6_:int = _roomEvents.roomId;
         if(_loc6_ == 0)
         {
            return;
         }
         if(!_SafeStr_6630.hasKey(_loc6_))
         {
            _SafeStr_6630.add(_loc6_,new _SafeCls_481());
         }
         var _loc2_:_SafeCls_481 = _SafeStr_6630.getValue(_loc6_);
         if(!_loc2_.hasKey(_loc3_))
         {
            _loc2_.add(_loc3_,new Vector.<String>());
         }
         var _loc4_:Vector.<String> = _loc2_.getValue(_loc3_);
         var _loc7_:int = _loc4_.indexOf(_loc5_);
         if(_loc7_ >= 0)
         {
            _loc4_.removeAt(_loc7_);
         }
         _loc4_.splice(0,0,_loc5_);
         if(_loc4_.length > MAX_HISTORY)
         {
            _loc4_.pop();
         }
      }
      
      public function getHistory(param1:int) : Vector.<String>
      {
         var _loc3_:int = _roomEvents.roomId;
         if(_loc3_ == 0)
         {
            return Vector.<String>([]);
         }
         if(!_SafeStr_6630.hasKey(_loc3_))
         {
            return Vector.<String>([]);
         }
         var _loc2_:_SafeCls_481 = _SafeStr_6630.getValue(_loc3_);
         if(!_loc2_.hasKey(param1))
         {
            return Vector.<String>([]);
         }
         return _loc2_.getValue(param1);
      }
      
      public function acquireNodeView(param1:WiredStyle) : IRegionWindow
      {
         var _loc3_:* = undefined;
         var _loc4_:_SafeCls_1728 = null;
         if(_SafeStr_6639.hasKey(param1))
         {
            _loc3_ = _SafeStr_6639.getValue(param1);
            if(_loc3_.length > 0)
            {
               return _loc3_.pop();
            }
         }
         if(!_windowTemplates.hasKey(param1))
         {
            _loc4_ = _roomEvents.wiredCtrl.presetManager.createLayout("search_tree_dropdown");
            _windowTemplates.add(param1,_loc4_.findChildByName("node_template"));
         }
         var _loc2_:IRegionWindow = _windowTemplates.getValue(param1);
         return _loc2_.clone() as IRegionWindow;
      }
      
      public function releaseNodeView(param1:WiredStyle, param2:IRegionWindow) : void
      {
         if(!_SafeStr_6639.hasKey(param1))
         {
            _SafeStr_6639.add(param1,new Vector.<IRegionWindow>());
         }
         _SafeStr_6639.getValue(param1).push(param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_6630 = "_-XK"
 * @identifier _SafeStr_6639 = "_-fJ"
 */
