package com.sulake.habbo.friendbar.view.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.ITextWindow;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class TextCropper implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4606:TextField;
      
      private var _SafeStr_6579:TextFormat;
      
      private var _SafeStr_10395:String = "...";
      
      private var _SafeStr_10443:int = 20;
      
      public function TextCropper()
      {
         super();
         _SafeStr_4606 = new TextField();
         _SafeStr_4606.autoSize = "left";
         _SafeStr_4606.antiAliasType = "advanced";
         _SafeStr_4606.gridFitType = "pixel";
         _SafeStr_6579 = _SafeStr_4606.defaultTextFormat;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4606 = null;
            _disposed = true;
         }
      }
      
      public function crop(param1:ITextWindow) : void
      {
         var _loc2_:int = 0;
         _SafeStr_6579.font = param1.fontFace;
         _SafeStr_6579.size = param1.fontSize;
         _SafeStr_6579.bold = param1.bold;
         _SafeStr_6579.italic = param1.italic;
         _SafeStr_4606.setTextFormat(_SafeStr_6579);
         _SafeStr_4606.text = param1.getLineText(0);
         var _loc3_:int = _SafeStr_4606.textWidth;
         if(_loc3_ > param1.width)
         {
            _loc2_ = _SafeStr_4606.getCharIndexAtPoint(param1.width - _SafeStr_10443,_SafeStr_4606.textHeight / 2);
            param1.text = param1.text.slice(0,_loc2_) + _SafeStr_10395;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4606 = "_-7k"
 * @identifier _SafeStr_6579 = "_-P2f"
 * @identifier _SafeStr_10395 = "_-Uf"
 * @identifier _SafeStr_10443 = "_-d1e"
 */
