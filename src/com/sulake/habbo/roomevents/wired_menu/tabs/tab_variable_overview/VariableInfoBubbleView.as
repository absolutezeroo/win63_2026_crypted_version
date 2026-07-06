package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.utils.FixedSizeStack;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class VariableInfoBubbleView implements _SafeCls_47, _SafeCls_64
   {
      
      private static const _SafeStr_11396:int = 18;
      
      public static const _SafeStr_10349:int = 3;
      
      private static const MAX_VERTICAL_LEAD_RATIO:Number = 0.05;
      
      private static var STATE_IDLE:int = 0;
      
      private static var STATE_AWAIT_TARGET_RECT:int = 1;
      
      private static var STATE_ACTIVE:int = 1;
      
      private var _disposed:Boolean;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_4597:int = STATE_IDLE;
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_9531:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_7018:int = 0;
      
      protected var _SafeStr_6573:FixedSizeStack = new FixedSizeStack(18);
      
      public function VariableInfoBubbleView(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         var _loc2_:XmlAsset = _roomEvents.assets.getAssetByName("variable_value_info_bubble_xml") as XmlAsset;
         _window = _roomEvents.windowManager.buildFromXML(_loc2_.content as XML,0) as _SafeCls_1828;
         _window.ignoreMouseEvents = true;
      }
      
      public function updateValue(param1:String) : void
      {
         if(_SafeStr_4597 == STATE_IDLE)
         {
            return;
         }
         valueText.text = param1;
      }
      
      public function setActive(param1:String, param2:int, param3:int, param4:Boolean) : void
      {
         if(_SafeStr_4597 != STATE_IDLE)
         {
            return;
         }
         valueText.text = param1;
         _SafeStr_4841 = param2;
         _SafeStr_4689 = param3;
         _SafeStr_9531 = param4;
         _SafeStr_4597 = STATE_AWAIT_TARGET_RECT;
      }
      
      public function setInactive() : void
      {
         valueText.text = "";
         _SafeStr_4841 = 0;
         _SafeStr_4689 = 0;
         _SafeStr_7018 = 0;
         _SafeStr_6573.reset();
         _SafeStr_4597 = STATE_IDLE;
         hide();
      }
      
      private function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         _window.visible = true;
         if(_window.parent == null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         else
         {
            _window.activate();
         }
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         _window.visible = false;
         if(_window.parent != null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function get valueText() : ITextWindow
      {
         return _window.findChildByName("value") as ITextWindow;
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_4597 == STATE_IDLE)
         {
            return;
         }
         var _loc13_:IRoomEngine = _roomEvents.roomEngine;
         var _loc3_:IRoomDesktop = _roomEvents.roomDesktop;
         var _loc8_:Rectangle = _loc13_.getRoomObjectBoundingRectangle(_loc13_.activeRoomId,_SafeStr_4841,_SafeStr_4689,_loc3_.getFirstCanvasId());
         var _loc9_:Point = _loc13_.getRoomObjectScreenLocation(_loc13_.activeRoomId,_SafeStr_4841,_SafeStr_4689,_loc3_.getFirstCanvasId());
         var _loc10_:Rectangle = _loc3_.getRoomViewRect();
         if(_loc8_ && _loc9_ && _loc10_)
         {
            _loc8_.offset(_loc10_.x,_loc10_.y);
            _loc9_.offset(_loc10_.x,_loc10_.y);
         }
         if(!_loc8_ || !_loc9_)
         {
            return;
         }
         var _loc2_:int = getOffset(_loc8_);
         var _loc4_:int = _loc9_.y - _loc8_.top;
         _SafeStr_6573.addValue(_loc4_);
         var _loc5_:int = _SafeStr_6573.getMax();
         if(_loc5_ < _SafeStr_7018 - 3)
         {
            _loc5_ = _SafeStr_7018 - 3;
         }
         var _loc12_:int = _loc9_.y - _loc5_;
         _SafeStr_7018 = _loc5_;
         var _loc7_:int = _loc8_.top + _loc2_;
         var _loc11_:int = _loc7_ - getMaximumVerticalLead(_loc8_);
         var _loc6_:int = _loc12_ + _loc2_;
         if(_loc6_ < _loc11_)
         {
            _loc6_ = _loc11_;
         }
         _window.x = _loc9_.x - _window.width / 2;
         _window.y = _loc6_;
         if(_SafeStr_4597 == STATE_AWAIT_TARGET_RECT)
         {
            _SafeStr_4597 = STATE_ACTIVE;
            show();
         }
      }
      
      private function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_window.height;
         if(_SafeStr_9531)
         {
            _loc2_ += param1.height > 50 ? 25 : 0;
         }
         else
         {
            _loc2_ -= 4;
         }
         return _loc2_;
      }
      
      private function getMaximumVerticalLead(param1:Rectangle) : int
      {
         return int(param1.height * 0.05);
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hide();
         _window.dispose();
         _window = null;
         _roomEvents = null;
         _SafeStr_6573 = null;
         _disposed = true;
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
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_6573 = "_-N2z"
 * @identifier _SafeStr_7018 = "_-X2v"
 * @identifier _SafeStr_9531 = "_-Gv"
 * @identifier _SafeStr_10349 = "_-V24"
 * @identifier _SafeStr_11396 = "_-lU"
 */
