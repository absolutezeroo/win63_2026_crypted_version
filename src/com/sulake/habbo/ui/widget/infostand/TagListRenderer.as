package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import flash.geom.Rectangle;
   
   public class TagListRenderer
   {
      
      private const MARGIN_X:int = 5;
      
      private const MARGIN_Y:int = 5;
      
      private var _SafeStr_4549:InfoStandWidget;
      
      private var _SafeStr_4791:Function;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_7010:Rectangle = null;
      
      private var _SafeStr_10185:int = 0;
      
      private var _SafeStr_7994:Array;
      
      public function TagListRenderer(param1:InfoStandWidget, param2:Function)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_4791 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         _SafeStr_4791 = null;
      }
      
      public function renderTags(param1:Array, param2:_SafeCls_1828, param3:Array) : int
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc9_:ITextWindow = null;
         var _loc7_:int = 0;
         _SafeStr_7994 = param3;
         if(_SafeStr_7994 != null)
         {
            _loc4_ = [];
            while(true)
            {
               _loc5_ = param1.pop();
               if(_loc5_ == null)
               {
                  break;
               }
               param3.indexOf(_loc5_) != -1 ? _loc4_.unshift(_loc5_) : _loc4_.push(_loc5_);
            }
            param1 = _loc4_;
         }
         while(param2.removeChildAt(0) != null)
         {
         }
         _SafeStr_10185 = 0;
         _offsetX = 0;
         _offsetY = 0;
         _SafeStr_7010 = param2.rectangle;
         _SafeStr_7010.height = 150;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc9_ = createTag(param1[_loc7_] as String);
            if(fit(_loc9_))
            {
               param2.addChild(_loc9_);
            }
            else
            {
               _loc9_.dispose();
            }
            _loc7_++;
         }
         var _loc8_:int = param2.numChildren;
         if(_loc8_ == 0)
         {
            return 0;
         }
         var _loc6_:_SafeCls_1728 = param2.getChildAt(param2.numChildren - 1);
         return _loc6_.bottom;
      }
      
      private function fit(param1:_SafeCls_1728) : Boolean
      {
         if(param1.width > _SafeStr_7010.width)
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
         param1.offset(_offsetX,_offsetY);
         _offsetX += param1.width + 5;
         return true;
      }
      
      private function createTag(param1:String) : ITextWindow
      {
         var _loc2_:XmlAsset = null;
         if(_SafeStr_7994 != null && _SafeStr_7994.indexOf(param1) != -1)
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("user_tag_highlighted") as XmlAsset;
         }
         else
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("user_tag") as XmlAsset;
         }
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:ITextWindow = _SafeStr_4549.windowManager.buildFromXML(_loc2_.content as XML) as ITextWindow;
         if(_loc3_ == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _loc3_.addEventListener("WME_CLICK",_SafeStr_4791);
         _loc3_.caption = param1;
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4791 = "_-E21"
 * @identifier _SafeStr_7010 = "_-Y2K"
 * @identifier _SafeStr_7994 = "_-sr"
 * @identifier _SafeStr_10185 = "_-O2A"
 */
