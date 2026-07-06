package com.sulake.habbo.ui.widget.effects
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_3596;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class EffectView
   {
      
      private const UPDATE_TIMER_MS:int = 1000;
      
      private var _SafeStr_4549:EffectsWidget;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4739:_SafeCls_3596;
      
      private var _bar:_SafeCls_1728;
      
      private var _maxWidth:Number;
      
      private var _SafeStr_5197:ITextWindow;
      
      private var _SafeStr_4902:Timer;
      
      private var _hilite:_SafeCls_1728;
      
      public function EffectView(param1:EffectsWidget, param2:_SafeCls_3596)
      {
         super();
         _SafeStr_4739 = param2;
         _SafeStr_4549 = param1;
         _SafeStr_4902 = new Timer(1000);
         _SafeStr_4902.addEventListener("timer",onUpdate);
         update();
      }
      
      public function get effect() : _SafeCls_3596
      {
         return _SafeStr_4739;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4902 != null)
         {
            _SafeStr_4902.stop();
            _SafeStr_4902.removeEventListener("timer",onUpdate);
            _SafeStr_4902 = null;
         }
         _SafeStr_4549 = null;
         _SafeStr_4739 = null;
         _bar = null;
         _SafeStr_5197 = null;
         _hilite = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function onUpdate(param1:Event = null) : void
      {
         var _loc2_:Number = NaN;
         if(_bar == null)
         {
            _SafeStr_4902.stop();
            return;
         }
         if(_SafeStr_4739.isActive)
         {
            _loc2_ = _SafeStr_4739.secondsLeft / _SafeStr_4739.duration;
            _bar.width = _loc2_ * _maxWidth;
         }
         else
         {
            _bar.width = 0;
            _SafeStr_4902.stop();
         }
         setTimeLeft();
      }
      
      private function setTimeLeft() : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc6_:String = null;
         if(_SafeStr_5197 == null)
         {
            _SafeStr_5197 = _window.findChildByName("time_left") as ITextWindow;
            if(_SafeStr_5197 == null)
            {
               return;
            }
         }
         if(!_SafeStr_4739.isActive)
         {
            _SafeStr_5197.caption = "${widgets.memenu.effects.activate}";
            return;
         }
         if(_SafeStr_4739.secondsLeft > 86400)
         {
            _SafeStr_5197.caption = "${widgets.memenu.effects.active.daysleft}";
            _loc8_ = _SafeStr_5197.text;
            _loc7_ = Math.floor(_SafeStr_4739.secondsLeft / 86400);
            _loc8_ = _loc8_.replace("%days_left%",_loc7_);
         }
         else
         {
            _SafeStr_5197.caption = "${widgets.memenu.effects.active.timeleft}";
            _loc8_ = _SafeStr_5197.text;
            _loc9_ = _SafeStr_4739.secondsLeft;
            _loc1_ = Math.floor(_loc9_ / 3600);
            _loc3_ = Math.floor(_loc9_ / 60) % 60;
            _loc2_ = _loc9_ % 60;
            _loc5_ = _loc1_ < 10 ? "0" : "";
            _loc4_ = _loc3_ < 10 ? "0" : "";
            _loc6_ = _loc2_ < 10 ? "0" : "";
            if(_loc1_ > 0)
            {
               _loc8_ = _loc8_.replace("%time_left%",_loc5_ + _loc1_ + ":" + _loc4_ + _loc3_ + ":" + _loc6_ + _loc2_);
            }
            else
            {
               _loc8_ = _loc8_.replace("%time_left%",_loc4_ + _loc3_ + ":" + _loc6_ + _loc2_);
            }
         }
         _SafeStr_5197.text = _loc8_;
      }
      
      public function update() : void
      {
         var _loc7_:_SafeCls_1728 = null;
         var _loc5_:XmlAsset = null;
         var _loc4_:_SafeCls_2013 = null;
         if(!_window)
         {
            _window = _SafeStr_4549.windowManager.createWindow("","",4,0,16) as _SafeCls_1828;
         }
         while(_window.numChildren > 0)
         {
            _loc7_ = _window.removeChildAt(0);
            _loc7_.dispose();
         }
         _bar = null;
         _hilite = null;
         _SafeStr_5197 = null;
         var _loc2_:String = "";
         if(_SafeStr_4739.isInUse)
         {
            _loc2_ = "memenu_effect_selected";
         }
         else if(_SafeStr_4739.isActive)
         {
            _loc2_ = "memenu_effect_unselected";
         }
         else
         {
            _loc2_ = "memenu_effect_inactive";
         }
         _loc5_ = _SafeStr_4549.assets.getAssetByName(_loc2_) as XmlAsset;
         var _loc6_:_SafeCls_1828 = _SafeStr_4549.windowManager.buildFromXML(_loc5_.content as XML) as _SafeCls_1828;
         _window.addChild(_loc6_);
         var _loc3_:ITextWindow = _window.findChildByName("effect_name") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = "${fx_" + _SafeStr_4739.type + "}";
         }
         var _loc8_:ITextWindow = _window.findChildByName("effect_amount") as ITextWindow;
         if(_loc8_ != null)
         {
            _loc8_.caption = _SafeStr_4739.amountInInventory + "";
         }
         var _loc1_:_SafeCls_1828 = _window.findChildByName("effect_amount_bg1") as _SafeCls_1828;
         if(_SafeStr_4739.amountInInventory < 2)
         {
            if(_loc1_ != null)
            {
               _loc1_.visible = false;
            }
         }
         if(_loc2_ == "memenu_effect_inactive")
         {
            _loc4_ = _window.findChildByName("activate_effect") as _SafeCls_2013;
            if(_loc4_ != null)
            {
               _loc4_.addEventListener("WME_CLICK",onMouseEvent);
            }
         }
         else
         {
            _loc6_.addEventListener("WME_CLICK",onMouseEvent);
            if(_SafeStr_4739.isActive)
            {
               _loc6_.addEventListener("WME_OVER",onMouseEvent);
               _loc6_.addEventListener("WME_OUT",onMouseEvent);
            }
            if(_SafeStr_4739.isInUse)
            {
               setElementImage("effect_hilite","memenu_fx_pause");
            }
            else
            {
               setElementImage("effect_hilite","memenu_fx_play");
            }
            _hilite = _window.findChildByName("effect_hilite");
            _hilite.visible = false;
         }
         setTimeLeft();
         _bar = _window.findChildByName("loader_bar");
         if(_bar != null)
         {
            _maxWidth = _bar.width;
            _SafeStr_4902.start();
            onUpdate();
         }
         if(_SafeStr_4739.icon)
         {
            setElementBitmap("effect_icon",_SafeStr_4739.icon);
         }
         _window.rectangle = _loc6_.rectangle;
      }
      
      private function setElementBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_2133 = _window.findChildByName(param1) as _SafeCls_2133;
         if(_loc3_ != null)
         {
            if(_loc3_.bitmap)
            {
               _loc3_.bitmap.dispose();
            }
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(0,0));
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         switch(param1.type)
         {
            case "WME_OVER":
               if(_hilite != null)
               {
                  _hilite.visible = true;
               }
               break;
            case "WME_OUT":
               if(_hilite != null)
               {
                  _hilite.visible = false;
               }
               break;
            case "WME_CLICK":
               _SafeStr_4549.selectEffect(_SafeStr_4739.type,_SafeStr_4739.isInUse);
         }
      }
      
      private function setElementImage(param1:String, param2:String) : void
      {
         var _loc4_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName(param2) as BitmapDataAsset;
         var _loc3_:BitmapData = _loc4_.content as BitmapData;
         setElementBitmap(param1,_loc3_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3596 = "_-oK"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4739 = "_-N1U"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5197 = "_-bG"
 */
