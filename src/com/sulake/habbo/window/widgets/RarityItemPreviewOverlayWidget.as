package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class RarityItemPreviewOverlayWidget implements IRarityItemPreviewOverlayWidget
   {
      
      public static const TYPE:String = "rarity_item_overlay_preview";
      
      private static const _SafeStr_10623:String = "rarity_item_overlay_preview:level";
      
      private static const RARITY_LEVEL_DEFAULT:PropertyStruct = new PropertyStruct("rarity_item_overlay_preview:level",0,"int");
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_8950:int;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9466:ITextWindow;
      
      public function RarityItemPreviewOverlayWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("rarity_item_overlay_preview_xml").content)));
         _SafeStr_9466 = _SafeStr_4667.findChildByName("level") as ITextWindow;
         _SafeStr_4738.rootWindow = _SafeStr_4667;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_8950 = param1;
         _SafeStr_9466.caption = param1.toString();
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(RARITY_LEVEL_DEFAULT.withValue(rarityLevel));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            var _loc3_:String = _loc2_.key;
            if("rarity_item_overlay_preview:level" === _loc3_)
            {
               rarityLevel = int(_loc2_.value);
            }
         }
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_8950 = "_-B0"
 * @identifier _SafeStr_9466 = "_-22E"
 * @identifier _SafeStr_10623 = "_-Ns"
 */
