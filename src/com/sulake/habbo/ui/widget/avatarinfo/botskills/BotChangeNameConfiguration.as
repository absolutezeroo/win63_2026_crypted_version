package com.sulake.habbo.ui.widget.avatarinfo.botskills
{
   import _SafePkg_2929._SafeCls_2928;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.widget.avatarinfo.AvatarInfoWidget;
   import flash.geom.Point;
   
   public class BotChangeNameConfiguration extends BotSkillConfigurationViewBase
   {
      
      private var _newName:String = "";
      
      public function BotChangeNameConfiguration(param1:AvatarInfoWidget)
      {
         super(param1);
      }
      
      override protected function get windowAssetName() : String
      {
         return "name_configuration_xml";
      }
      
      override protected function get skillType() : int
      {
         return 5;
      }
      
      override public function dispose() : void
      {
         close();
         super.dispose();
      }
      
      override public function open(param1:int, param2:Point = null) : void
      {
         super.open(param1,param2);
         _window.procedure = procedure;
      }
      
      override public function parseConfiguration(param1:String) : void
      {
         nameInput = param1;
      }
      
      private function set nameInput(param1:String) : void
      {
         _newName = param1;
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("name_input"));
         _loc2_.text = _newName;
         _loc2_.activate();
      }
      
      override protected function deactivateInputs() : void
      {
         _window.findChildByName("name_input").deactivate();
      }
      
      private function procedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "save_button":
                  _SafeStr_4549.handler.container.connection.send(new _SafeCls_2928(_SafeStr_6226,5,_newName));
                  close();
                  break;
               case "cancel_button":
                  close();
            }
         }
         if(param1.type == "WKE_KEY_UP")
         {
            _newName = ITextWindow(_window.findChildByName("name_input")).text;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2928 = "_-V1i"
 * @identifier _SafePkg_2929 = "_-Cd"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6226 = "_-E1N"
 */
