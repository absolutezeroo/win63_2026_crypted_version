package com.sulake.habbo.ui.widget.avatarinfo.botskills
{
   import _SafePkg_2511._SafeCls_2595;
   import _SafePkg_2929._SafeCls_3415;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.ui.widget.avatarinfo.AvatarInfoWidget;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BotSkillConfigurationViewBase implements _SafeCls_2698
   {
      
      private var _SafeStr_6351:IMessageEvent;
      
      protected var _SafeStr_4549:AvatarInfoWidget;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_6226:int;
      
      public function BotSkillConfigurationViewBase(param1:AvatarInfoWidget)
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
         if(_SafeStr_4549)
         {
            if(_SafeStr_4549.handler.container.connection && _SafeStr_6351)
            {
               _SafeStr_4549.handler.container.connection.removeMessageEvent(_SafeStr_6351);
               _SafeStr_6351 = null;
            }
            _SafeStr_4549 = null;
         }
         _SafeStr_6226 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4549 == null;
      }
      
      public function open(param1:int, param2:Point = null) : void
      {
         var _loc3_:XML = null;
         var _loc4_:Rectangle = null;
         _SafeStr_6226 = param1;
         if(!_SafeStr_6351)
         {
            _SafeStr_6351 = new _SafeCls_2595(onBotCommandConfigurationEvent);
            _SafeStr_4549.handler.container.connection.addMessageEvent(_SafeStr_6351);
         }
         _SafeStr_4549.handler.container.connection.send(new _SafeCls_3415(_SafeStr_6226,skillType));
         if(!_window)
         {
            _loc3_ = _SafeStr_4549.assets.getAssetByName(windowAssetName).content as XML;
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc3_,1) as _SafeCls_1828;
         }
         if(param2)
         {
            _loc4_ = _window.rectangle;
            _window.x = param2.x - _loc4_.width / 2;
            _window.y = param2.y - _loc4_.height;
         }
         fitToScreen();
         _window.visible = true;
         deactivateInputs();
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function parseConfiguration(param1:String) : void
      {
      }
      
      protected function deactivateInputs() : void
      {
      }
      
      protected function get windowAssetName() : String
      {
         return "";
      }
      
      protected function get skillType() : int
      {
         return -1;
      }
      
      private function onBotCommandConfigurationEvent(param1:_SafeCls_2595) : void
      {
         if(param1.getParser().botId == _SafeStr_6226 && param1.getParser().commandId == skillType)
         {
            parseConfiguration(param1.getParser().data);
         }
      }
      
      private function fitToScreen() : void
      {
         var _loc1_:Rectangle = new Rectangle();
         _window.getGlobalRectangle(_loc1_);
         if(_loc1_.top < 0)
         {
            _window.y += -_loc1_.top;
         }
         if(_loc1_.left < 0)
         {
            _window.x += -_loc1_.left;
         }
         if(_loc1_.right > _window.desktop.width)
         {
            _window.x -= _loc1_.right - _window.desktop.width;
         }
         if(_loc1_.bottom > _window.desktop.height)
         {
            _window.y -= _loc1_.bottom - _window.desktop.height;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2595 = "_-F1V"
 * @identifier _SafeCls_2698 = "_-91a"
 * @identifier _SafeCls_3415 = "_-M1G"
 * @identifier _SafePkg_2511 = "_-31w"
 * @identifier _SafePkg_2929 = "_-Cd"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_6351 = "_-Pp"
 */
