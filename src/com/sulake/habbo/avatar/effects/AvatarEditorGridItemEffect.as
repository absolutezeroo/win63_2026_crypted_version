package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_3781;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class AvatarEditorGridItemEffect
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _SafeStr_7496:Boolean = false;
      
      private var _SafeStr_8373:_SafeCls_3781;
      
      public function AvatarEditorGridItemEffect(param1:_SafeCls_3781, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super();
         _window = _SafeCls_1828(param2.buildFromXML(param3.getAssetByName("avatar_editor_effect_griditem_xml").content as XML));
         _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         _SafeStr_8373 = param1;
         if(param1 != null)
         {
            bitmap = param1.icon;
            amount = param1.amountInInventory;
            if(param1.isPermanent)
            {
               setSecondsLeft(param1.duration,param1.duration);
            }
            else if(param1.isActive)
            {
               setSecondsLeft(param1.secondsLeft,param1.duration);
            }
         }
         else
         {
            bitmap = BitmapData(param2.assets.getAssetByName("avatar_editor_generic_remove_selection").content);
            amount = 1;
         }
         selected = false;
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMousetOut);
      }
      
      public function get effectType() : int
      {
         return _SafeStr_8373 != null ? _SafeStr_8373.type : -1;
      }
      
      private function onMousetOut(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7496)
         {
            _SafeStr_5584.visible = false;
         }
         _SafeStr_5584.blend = 1;
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7496)
         {
            _SafeStr_5584.visible = true;
            _SafeStr_5584.blend = 0.5;
         }
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
         _SafeStr_5584.visible = _SafeStr_7496;
         _SafeStr_5584.blend = 1;
      }
      
      private function set bitmap(param1:BitmapData) : void
      {
         _SafeCls_2133(_window.findChildByName("bitmap")).bitmap = param1;
      }
      
      private function set amount(param1:int) : void
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("effect_amount_bg1"));
         var _loc3_:ITextWindow = ITextWindow(_window.findChildByName("effect_amount"));
         _loc2_.visible = param1 > 1;
         _loc3_.text = param1.toString();
      }
      
      private function setSecondsLeft(param1:int, param2:int) : void
      {
         _window.findChildByName("duration_container").visible = true;
         var _loc5_:_SafeCls_2133 = _SafeCls_2133(_window.findChildByName("progress_bar"));
         var _loc3_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,false,0);
         var _loc4_:Rectangle = new Rectangle(0,0,int(_loc3_.width * (param1 / param2)),_loc3_.height);
         _loc3_.fillRect(_loc4_,2146080);
         _loc5_.bitmap = _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3781 = "_-LT"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_8373 = "_-F26"
 */
