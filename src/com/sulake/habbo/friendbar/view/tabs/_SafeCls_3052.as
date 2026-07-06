package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.motion.Combo;
   import com.sulake.core.window.motion.EaseOut;
   import com.sulake.core.window.motion.MoveBy;
   import com.sulake.core.window.motion.ResizeTo;
   import com.sulake.core.window.motion._SafeCls_3405;
   import flash.display.BitmapData;
   
   public class _SafeCls_3052 extends Tab
   {
      
      protected static const ICON:String = "icon";
      
      protected static const _SafeStr_11314:String = "text";
      
      protected static const HEADER:String = "header";
      
      protected static const LABEL:String = "label";
      
      protected static const _SafeStr_10357:String = "button";
      
      private static const _SafeStr_11221:String = "add_friends_tab_xml";
      
      private static const ICON_RESOURCE:String = "find_friends_icon_png";
      
      private static var _SafeStr_7379:int = -1;
      
      private static const DEFAULT_COLOR:uint = 8374494;
      
      private static const _SafeStr_10647:uint = 9560569;
      
      private static const _SafeStr_7347:Array = [];
      
      private static const _SafeStr_7357:Array = [];
      
      public function _SafeCls_3052()
      {
         super();
      }
      
      public static function allocate() : _SafeCls_3052
      {
         var _loc1_:_SafeCls_3052 = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new _SafeCls_3052();
         _loc1_._SafeStr_4656 = false;
         _loc1_._window = _loc1_.allocateEntityWindow();
         return _loc1_;
      }
      
      public function allocateEntityWindow() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1828 = _SafeStr_7357.length > 0 ? _SafeStr_7357.pop() : WINDOWING.buildFromXML(ASSETS.getAssetByName("add_friends_tab_xml").content as XML) as _SafeCls_1828;
         var _loc4_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("header"));
         _loc1_.addEventListener("WME_CLICK",onMouseClick);
         _loc1_.addEventListener("WME_OVER",onMouseOver);
         _loc1_.addEventListener("WME_OUT",onMouseOut);
         _loc4_.addEventListener("WME_CLICK",onMouseClick);
         _loc4_.addEventListener("WME_OVER",onMouseOver);
         _loc4_.addEventListener("WME_OUT",onMouseOut);
         if(_SafeStr_7379 < 0)
         {
            _SafeStr_7379 = _loc1_.height;
         }
         _loc1_.height = HEIGHT;
         var _loc3_:_SafeCls_2133 = _loc1_.findChildByName("icon") as _SafeCls_2133;
         _loc3_.disposesBitmap = false;
         if(ASSETS.getAssetByName("find_friends_icon_png") != null)
         {
            _loc3_.bitmap = ASSETS.getAssetByName("find_friends_icon_png").content as BitmapData;
         }
         var _loc2_:_SafeCls_1728 = _loc1_.findChildByName("button");
         _loc2_.addEventListener("WME_CLICK",onButtonClick);
         var _loc5_:_SafeCls_1728 = _loc1_.findChildByName("text");
         _loc5_.visible = false;
         return _loc1_;
      }
      
      private function releaseEntityWindow(param1:_SafeCls_1828) : void
      {
         var _loc2_:IRegionWindow = null;
         if(param1 && !param1.disposed)
         {
            param1.procedure = null;
            param1.removeEventListener("WME_CLICK",onMouseClick);
            param1.removeEventListener("WME_OVER",onMouseOver);
            param1.removeEventListener("WME_OUT",onMouseOut);
            _loc2_ = IRegionWindow(param1.findChildByName("header"));
            _loc2_.removeEventListener("WME_CLICK",onMouseClick);
            _loc2_.removeEventListener("WME_OVER",onMouseOver);
            _loc2_.removeEventListener("WME_OUT",onMouseOut);
            param1.findChildByName("button").removeEventListener("WME_CLICK",onButtonClick);
            param1.findChildByName("text").visible = false;
            param1.width = WIDTH;
            param1.height = HEIGHT;
            if(_SafeStr_7357.indexOf(param1) == -1)
            {
               _SafeStr_7357.push(param1);
            }
         }
      }
      
      override public function select(param1:Boolean) : void
      {
         if(!selected)
         {
            if(param1 && false)
            {
               _SafeCls_3405.runMotion(new Combo(new EaseOut(new ResizeTo(_window,80,_window.width,_SafeStr_7379),3),new EaseOut(new MoveBy(_window,80,_window.x,-(_SafeStr_7379 - HEIGHT)),3)));
            }
            else
            {
               _window.height = _SafeStr_7379;
               _window.y = HEIGHT - _window.height;
            }
            _window.findChildByName("text").visible = true;
            super.select(param1);
         }
      }
      
      override public function deselect(param1:Boolean) : void
      {
         if(selected)
         {
            _window.findChildByName("text").visible = false;
            _window.height = HEIGHT;
            _window.y = 0;
            super.deselect(param1);
         }
      }
      
      override public function recycle() : void
      {
         if(!disposed)
         {
            if(!_SafeStr_4656)
            {
               if(_window)
               {
                  releaseEntityWindow(_window);
                  _window = null;
               }
               _SafeStr_4656 = true;
               _SafeStr_7347.push(this);
            }
         }
      }
      
      override protected function expose() : void
      {
         super.expose();
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      override protected function conceal() : void
      {
         super.conceal();
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      private function onButtonClick(param1:WindowMouseEvent) : void
      {
         if(!disposed && !recycled)
         {
            DATA.findNewFriends();
            deselect(true);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3052 = "_-42Y"
 * @identifier _SafeCls_3405 = "_-V25"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_7357 = "_-21l"
 * @identifier _SafeStr_7379 = "_-L2W"
 * @identifier _SafeStr_10357 = "_-T24"
 * @identifier _SafeStr_10647 = "_-U2J"
 * @identifier _SafeStr_11221 = "_-uQ"
 * @identifier _SafeStr_11314 = "_-T1Q"
 */
