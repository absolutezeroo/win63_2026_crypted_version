package com.sulake.habbo.friendlist
{
   import com.sulake.core.window._SafeCls_1828;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class OpenedToWebPopup
   {
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_5328:_SafeCls_1828;
      
      private var _SafeStr_4902:Timer;
      
      public function OpenedToWebPopup(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
      }
      
      public function show(param1:int, param2:int) : void
      {
         if(_SafeStr_5328 != null)
         {
            close(null);
         }
         _SafeStr_5328 = getOpenedToWebAlert();
         if(_SafeStr_4902 != null)
         {
            _SafeStr_4902.stop();
         }
         _SafeStr_4902 = new Timer(2000,1);
         _SafeStr_4902.addEventListener("timer",close);
         _SafeStr_4902.start();
         _SafeStr_5328.x = param1;
         _SafeStr_5328.y = param2;
      }
      
      private function close(param1:Event) : void
      {
         _SafeStr_5328.destroy();
         _SafeStr_5328 = null;
      }
      
      private function getOpenedToWebAlert() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_friendList.getXmlWindow("opened_to_web_popup"));
         _friendList.refreshButton(_loc1_,"opened_to_web",true,null,0);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5328 = "_-z1G"
 */
