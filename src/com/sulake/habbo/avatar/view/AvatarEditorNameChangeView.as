package com.sulake.habbo.avatar.view
{
   import _SafePkg_1759._SafeCls_2167;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.AvatarEditorView;
   import com.sulake.habbo.avatar.HabboAvatarEditorManager;
   
   public class AvatarEditorNameChangeView
   {
      
      private static var NAME_SUGGESTION_BG_COLOR:uint = 13232628;
      
      private static var NAME_SUGGESTION_BG_COLOR_OVER:uint = 11129827;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_4684:AvatarEditorView;
      
      private var _SafeStr_4571:HabboAvatarEditorManager;
      
      private var _SafeStr_6704:AvatarEditorNameSuggestionListRenderer;
      
      private var _checkedName:String;
      
      private var _pendingName:String;
      
      private var _SafeStr_6625:Boolean = false;
      
      public function AvatarEditorNameChangeView(param1:AvatarEditorView, param2:int, param3:int)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4571 = _SafeStr_4684.editor.manager;
         _window = _SafeCls_2110(_SafeStr_4571.windowManager.buildFromXML(XML(new HabboAvatarEditorCom.avatar_editor_name_change())));
         _window.x = param2;
         var _loc4_:int = int(_SafeStr_4571.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc4_)
         {
            _window.x = _loc4_ - _window.width;
         }
         _window.y = param3;
         initControls();
      }
      
      private function initControls() : void
      {
         _window.procedure = windowEventHandler;
         var _loc1_:_SafeCls_2013 = _window.findChildByName("select_name_button") as _SafeCls_2013;
         if(_loc1_)
         {
            _loc1_.disable();
         }
      }
      
      public function focus() : void
      {
         _window.activate();
      }
      
      public function nameCheckWaitBegin() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         if(_window && !_window.disposed)
         {
            _loc1_ = _window.findChildByName("select_name_button");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("check_name_button");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("input");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("info_text");
            if(_loc1_)
            {
               _loc1_.caption = _SafeStr_4571.localization.getLocalization("help.tutorial.name.wait_while_checking");
            }
         }
         _SafeStr_6625 = true;
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc4_:ITextFieldWindow = null;
         if(!_SafeStr_6625)
         {
            if(param1.type == "WE_CHANGE")
            {
               if(param2.name == "input")
               {
                  _loc3_ = _window.findChildByName("select_name_button");
                  _loc4_ = param2 as ITextFieldWindow;
                  if(_loc3_ && _loc4_)
                  {
                     if(_loc4_.text.length > 2)
                     {
                        _loc3_.enable();
                     }
                     else
                     {
                        _loc3_.disable();
                     }
                  }
               }
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc5_:String = param2.name;
         if("check_name_button" === _loc5_)
         {
            _SafeStr_4571.handler.checkName(getName());
            nameCheckWaitBegin();
         }
      }
      
      private function getName() : String
      {
         var _loc1_:ITextFieldWindow = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("input") as ITextFieldWindow;
            if(_loc1_)
            {
               return _loc1_.text;
            }
         }
         return null;
      }
      
      public function set checkedName(param1:String) : void
      {
         _checkedName = param1;
         if(_pendingName == _checkedName)
         {
            return;
         }
         setNameAvailableView();
      }
      
      public function setNameAvailableView() : void
      {
         if(_window == null)
         {
            return;
         }
         nameCheckWaitEnd(true);
         var _loc2_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_4571.localization.registerParameter("help.tutorial.name.available","name",_checkedName);
         _loc2_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.available");
         var _loc3_:ITextFieldWindow = _window.findChildByName("input") as ITextFieldWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = _checkedName;
         var _loc1_:_SafeCls_1828 = _window.findChildByName("suggestions") as _SafeCls_1828;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      public function setNameNotAvailableView(param1:int, param2:String, param3:Array) : void
      {
         var _loc8_:int = 0;
         var _loc6_:_SafeCls_1728 = null;
         nameCheckWaitEnd(false);
         _pendingName = null;
         _checkedName = null;
         if(_window == null)
         {
            return;
         }
         var _loc5_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc5_ == null)
         {
            return;
         }
         switch(param1)
         {
            case _SafeCls_2167._SafeStr_7868:
               _SafeStr_4571.localization.registerParameter("help.tutorial.name.taken","name",param2);
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.taken");
               break;
            case _SafeCls_2167._SafeStr_7846:
               _SafeStr_4571.localization.registerParameter("help.tutorial.name.invalid","name",param2);
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.invalid");
               break;
            case _SafeCls_2167._SafeStr_7798:
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.long");
               break;
            case _SafeCls_2167._SafeStr_8254:
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.short");
               break;
            case _SafeCls_2167._SafeStr_7051:
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.change_not_allowed");
               break;
            case _SafeCls_2167._SafeStr_8550:
               _loc5_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.merge_hotel_down");
               break;
            case _SafeCls_2167._SafeStr_9034:
         }
         var _loc4_:_SafeCls_1828 = _window.findChildByName("suggestions") as _SafeCls_1828;
         if(_loc4_ == null)
         {
            return;
         }
         if(param1 == _SafeCls_2167._SafeStr_8550 || param1 == _SafeCls_2167._SafeStr_7051)
         {
            _loc4_.visible = false;
            return;
         }
         _loc4_.visible = true;
         _SafeStr_6704 = new AvatarEditorNameSuggestionListRenderer(_SafeStr_4571);
         var _loc7_:int = _SafeStr_6704.render(param3,_loc4_);
         _loc8_ = 0;
         while(_loc8_ < _loc4_.numChildren)
         {
            _loc6_ = _loc4_.getChildAt(_loc8_);
            _loc6_.color = NAME_SUGGESTION_BG_COLOR;
            _loc6_.addEventListener("WME_CLICK",nameSelected);
            _loc6_.addEventListener("WME_OVER",nameOver);
            _loc6_.addEventListener("WME_OUT",nameOut);
            _loc8_++;
         }
      }
      
      public function nameCheckWaitEnd(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(_window && !_window.disposed)
         {
            if(param1)
            {
               _loc2_ = _window.findChildByName("select_name_button");
               if(_loc2_)
               {
                  _loc2_.enable();
               }
            }
            _loc2_ = _window.findChildByName("check_name_button");
            if(_loc2_)
            {
               _loc2_.enable();
            }
            _loc2_ = _window.findChildByName("input");
            if(_loc2_)
            {
               _loc2_.enable();
            }
         }
         _SafeStr_6625 = false;
      }
      
      public function setNormalView() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = _SafeStr_4571.localization.getLocalization("help.tutorial.name.info");
         var _loc1_:_SafeCls_1828 = _window.findChildByName("suggestions") as _SafeCls_1828;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      private function nameSelected(param1:WindowMouseEvent) : void
      {
         nameCheckWaitEnd(true);
         var _loc4_:ITextWindow = param1.target as ITextWindow;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:String = _loc4_.text;
         setNormalView();
         var _loc2_:ITextFieldWindow = _window.findChildByName("input") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = _loc3_;
      }
      
      private function nameOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = param1.target as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.color = NAME_SUGGESTION_BG_COLOR_OVER;
         }
      }
      
      private function nameOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = param1.target as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.color = NAME_SUGGESTION_BG_COLOR;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2167 = "_-R2Q"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_6625 = "_-uM"
 * @identifier _SafeStr_6704 = "_-Tb"
 * @identifier _SafeStr_7051 = "_-r1v"
 * @identifier _SafeStr_7798 = "_-K18"
 * @identifier _SafeStr_7846 = "_-FN"
 * @identifier _SafeStr_7868 = "_-a4"
 * @identifier _SafeStr_8254 = "_-V1Y"
 * @identifier _SafeStr_8550 = "_-SO"
 * @identifier _SafeStr_9034 = "_-Y1M"
 */
