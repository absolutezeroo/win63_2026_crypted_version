package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   
   public class TrophyView implements ITrophyView
   {
      
      private var _SafeStr_4549:ITrophyFurniWidget;
      
      private var _window:_SafeCls_1828;
      
      public function TrophyView(param1:ITrophyFurniWidget)
      {
         super();
         _SafeStr_4549 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4549 = null;
      }
      
      public function showInterface() : Boolean
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc9_:_SafeCls_1828 = null;
         var _loc11_:ITextWindow = null;
         var _loc6_:ITextWindow = null;
         var _loc3_:ITextWindow = null;
         var _loc7_:ITextWindow = null;
         var _loc5_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         var _loc8_:_SafeCls_2133 = null;
         var _loc10_:_SafeCls_1742 = _SafeStr_4549.assets.getAssetByName("trophy");
         var _loc1_:XmlAsset = XmlAsset(_loc10_);
         if(_loc1_ == null)
         {
            return false;
         }
         if(_window == null)
         {
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         }
         _window.center();
         _loc2_ = _window.findChildByName("close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc9_ = _window.findChildByName("title_bg") as _SafeCls_1828;
         if(_loc9_ != null)
         {
            _loc9_.color = _SafeStr_4549.headerColor;
         }
         _loc11_ = _window.findChildByName("title") as ITextWindow;
         if(_loc11_ != null)
         {
            _loc11_.text = _SafeStr_4549.frameTitle;
         }
         _loc6_ = _window.findChildByName("greeting") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.text = _SafeStr_4549.message.replace(/\\r/g,"\n");
         }
         _loc3_ = _window.findChildByName("date") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.text = _SafeStr_4549.date;
         }
         _loc7_ = _window.findChildByName("name") as ITextWindow;
         if(_loc7_ != null)
         {
            _loc7_.text = _SafeStr_4549.name;
         }
         _loc5_ = _SafeStr_4549.assets.getAssetByName(TrophyTheme.getBackgroundAssetName(_SafeStr_4549.backgroundTheme)) as BitmapDataAsset;
         _loc8_ = _window.findChildByName("trophy_bg") as _SafeCls_2133;
         if(_loc8_ != null)
         {
            _loc8_.color = uint(_SafeStr_4549.color);
         }
         if(_loc5_ != null && _loc8_ != null)
         {
            _loc4_ = _loc5_.content as BitmapData;
            _loc8_.bitmap = _loc4_;
         }
         return true;
      }
      
      public function disposeInterface() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         disposeInterface();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 */
