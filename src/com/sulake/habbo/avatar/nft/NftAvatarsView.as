package com.sulake.habbo.avatar.nft
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   
   public class NftAvatarsView implements _SafeCls_4089
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4570:NftAvatarsModel;
      
      private var _SafeStr_6329:IItemGridWindow;
      
      public function NftAvatarsView(param1:NftAvatarsModel)
      {
         super();
         _SafeStr_4570 = param1;
      }
      
      public function init() : void
      {
         if(_SafeStr_6329)
         {
            _SafeStr_6329.removeGridItems();
         }
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("nfts") as _SafeCls_1828;
            _SafeStr_6329 = _window.findChildByName("nfts") as IItemGridWindow;
            _window.visible = false;
         }
         update();
      }
      
      public function dispose() : void
      {
         _SafeStr_6329.removeGridItems();
         _window = null;
         _SafeStr_4570 = null;
      }
      
      public function update() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         _SafeStr_6329.removeGridItems();
         for each(var _loc1_ in _SafeStr_4570.nftAvatars)
         {
            _loc2_ = _loc1_.view.window;
            _SafeStr_6329.addGridItem(_loc2_);
            _loc2_.procedure = nftAvatarsEventProc;
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _window;
      }
      
      private function nftAvatarsEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         var _loc3_:int = 0;
         if(param2 == null)
         {
            param2 = param1.target as _SafeCls_1728;
         }
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_6329.getGridItemIndex(param2.parent);
            _SafeStr_4570.selectNftAvatar(_loc3_);
         }
      }
      
      public function switchCategory(param1:String) : void
      {
      }
      
      public function showPalettes(param1:String, param2:int) : void
      {
      }
      
      public function reset() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4089 = "_-a"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_6329 = "_-q13"
 */
