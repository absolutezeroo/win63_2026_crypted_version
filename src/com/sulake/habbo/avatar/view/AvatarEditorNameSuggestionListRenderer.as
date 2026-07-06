package com.sulake.habbo.avatar.view
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.avatar.HabboAvatarEditorManager;
   import flash.geom.Rectangle;
   
   public class AvatarEditorNameSuggestionListRenderer
   {
      
      private const MARGIN_X:int = 5;
      
      private const MARGIN_Y:int = 5;
      
      private var _SafeStr_4571:HabboAvatarEditorManager;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_10185:int = 0;
      
      private var _SafeStr_7010:Rectangle = null;
      
      public function AvatarEditorNameSuggestionListRenderer(param1:HabboAvatarEditorManager)
      {
         super();
         this._SafeStr_4571 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4571 = null;
      }
      
      public function render(param1:Array, param2:_SafeCls_1828) : int
      {
         var _loc7_:_SafeCls_1728 = null;
         var _loc4_:ITextWindow = null;
         var _loc5_:int = 0;
         while(param2.numChildren > 0)
         {
            _loc7_ = param2.removeChildAt(0);
            _loc7_.dispose();
         }
         param2.parent.invalidate();
         _SafeStr_10185 = 0;
         _offsetX = 0;
         _offsetY = 0;
         _SafeStr_7010 = param2.rectangle;
         _SafeStr_7010.height = 150;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = createItem(param1[_loc5_] as String);
            if(fit(_loc4_))
            {
               param2.addChild(_loc4_);
            }
            else
            {
               _loc4_.dispose();
            }
            _loc5_++;
         }
         var _loc6_:int = param2.numChildren;
         if(_loc6_ == 0)
         {
            return 0;
         }
         var _loc3_:_SafeCls_1728 = param2.getChildAt(param2.numChildren - 1);
         return _loc3_.bottom;
      }
      
      private function fit(param1:_SafeCls_1728) : Boolean
      {
         if(param1.width > _SafeStr_7010.width || param1.width < 2)
         {
            return false;
         }
         if(_offsetY + param1.height > _SafeStr_7010.height)
         {
            return false;
         }
         if(_offsetX + param1.width > _SafeStr_7010.width)
         {
            _offsetX = 0;
            _offsetY += param1.height + 5;
            return fit(param1);
         }
         param1.x += _offsetX;
         param1.y += _offsetY;
         _offsetX += param1.width + 5;
         return true;
      }
      
      private function createItem(param1:String) : ITextWindow
      {
         var _loc2_:ITextWindow = _SafeStr_4571.windowManager.buildFromXML(XML(HabboAvatarEditorCom.avatar_editor_name_change_item)) as ITextWindow;
         if(_loc2_ == null)
         {
            return null;
         }
         _loc2_.text = param1;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_7010 = "_-Y2K"
 * @identifier _SafeStr_10185 = "_-O2A"
 */
