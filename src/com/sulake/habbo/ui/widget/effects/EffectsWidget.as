package com.sulake.habbo.ui.widget.effects
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_3455;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_3596;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Rectangle;
   
   public class EffectsWidget extends RoomWidgetBase
   {
      
      private static const LIST_HEIGHT_MAX:int = 320;
      
      private static const LIST_HEIGHT_MIN:int = 48;
      
      private static const TOOLBAR_MARGIN:int = 2;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4652:IScrollableListWindow;
      
      private var _SafeStr_5226:_SafeCls_481;
      
      public function EffectsWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
         this.handler.widget = this;
         _SafeStr_5226 = new _SafeCls_481();
      }
      
      public function get handler() : _SafeCls_3455
      {
         return _SafeStr_4574 as _SafeCls_3455;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5226)
         {
            for each(var _loc1_ in _SafeStr_5226)
            {
               _loc1_.dispose();
            }
            _SafeStr_5226.dispose();
            _SafeStr_5226 = null;
         }
         _SafeStr_4652 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         super.dispose();
      }
      
      public function open() : void
      {
         var _loc2_:XmlAsset = null;
         var _loc1_:Rectangle = null;
         var _loc3_:_SafeCls_1728 = null;
         if(!_SafeStr_4550)
         {
            _loc2_ = assets.getAssetByName("effects_widget") as XmlAsset;
            _SafeStr_4550 = windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
            _loc1_ = handler.container.toolbar.getRect();
            _SafeStr_4550.x = _loc1_.right + 2;
            _SafeStr_4550.y = _loc1_.bottom - _SafeStr_4550.height;
            _SafeStr_4652 = _SafeStr_4550.findChildByName("list") as IScrollableListWindow;
            _loc3_ = _SafeStr_4550.findChildByName("close");
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         update();
         _SafeStr_4550.visible = true;
      }
      
      public function update() : void
      {
         var _loc1_:EffectView = null;
         var _loc4_:int = 0;
         var _loc2_:Array = this.handler.container.inventory.getAvatarEffects();
         for each(var _loc3_ in _loc2_)
         {
            _loc1_ = _SafeStr_5226.getValue(_loc3_.type) as EffectView;
            if(_loc1_)
            {
               _loc1_.update();
            }
            else
            {
               _loc1_ = new EffectView(this,_loc3_);
               _SafeStr_5226.add(_loc3_.type,_loc1_);
               _SafeStr_4652.addListItem(_loc1_.window);
            }
         }
         _loc4_ = _SafeStr_5226.length - 1;
         while(_loc4_ >= 0)
         {
            _loc1_ = _SafeStr_5226.getWithIndex(_loc4_);
            if(_loc2_.indexOf(_loc1_.effect) == -1)
            {
               _SafeStr_4652.removeListItem(_loc1_.window);
               _SafeStr_5226.remove(_SafeStr_5226.getKey(_loc4_));
               _loc1_.dispose();
            }
            _loc4_--;
         }
         var _loc5_:int = int(_SafeStr_4652.scrollableRegion.height);
         _SafeStr_4652.height = Math.max(Math.min(_loc5_,320),48);
         _SafeStr_4550.findChildByName("no_effects").visible = _loc2_.length == 0;
      }
      
      public function selectEffect(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            handler.container.inventory.setEffectDeselected(param1);
         }
         else
         {
            handler.container.inventory.setEffectSelected(param1);
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4550.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3455 = "_-723"
 * @identifier _SafeCls_3596 = "_-oK"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5226 = "_-xd"
 */
