package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class _SafeCls_3739 extends Tab
   {
      
      protected static const ICON:String = "icon";
      
      protected static const HEADER:String = "header";
      
      private static const _SafeStr_11221:String = "new_open_messenger_tab_xml";
      
      private static const DEFAULT_COLOR:uint = 8374494;
      
      private static const _SafeStr_10647:uint = 9560569;
      
      private static const FRIENDS_Y_PADDING:int = 10;
      
      private static const _SafeStr_7347:Array = [];
      
      private static const _SafeStr_7357:Array = [];
      
      public function _SafeCls_3739()
      {
         super();
      }
      
      public static function allocate() : _SafeCls_3739
      {
         var _loc1_:_SafeCls_3739 = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new _SafeCls_3739();
         _loc1_._SafeStr_4656 = false;
         _loc1_._window = _loc1_.allocateEntityWindow();
         return _loc1_;
      }
      
      public function allocateEntityWindow() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1828 = _SafeStr_7357.length > 0 ? _SafeStr_7357.pop() : WINDOWING.buildFromXML(ASSETS.getAssetByName("new_open_messenger_tab_xml").content as XML) as _SafeCls_1828;
         _loc1_.addEventListener("WME_CLICK",onButtonClick);
         _loc1_.addEventListener("WME_OVER",onMouseOver);
         _loc1_.addEventListener("WME_OUT",onMouseOut);
         _loc1_.height = HEIGHT;
         return _loc1_;
      }
      
      private function releaseEntityWindow(param1:_SafeCls_1828) : void
      {
         if(param1 && !param1.disposed)
         {
            param1.procedure = null;
            param1.removeEventListener("WME_CLICK",onMouseClick);
            param1.removeEventListener("WME_OVER",onMouseOver);
            param1.removeEventListener("WME_OUT",onMouseOut);
            param1.width = WIDTH;
            param1.height = HEIGHT;
            if(_SafeStr_7357.indexOf(param1) == -1)
            {
               _SafeStr_7357.push(param1);
            }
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
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      override protected function conceal() : void
      {
         super.conceal();
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      private function onButtonClick(param1:WindowMouseEvent) : void
      {
         if(!disposed && !recycled)
         {
            DATA.toggleMessenger();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3739 = "_-w1e"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_7357 = "_-21l"
 * @identifier _SafeStr_10647 = "_-U2J"
 * @identifier _SafeStr_11221 = "_-uQ"
 */
