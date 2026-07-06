package com.sulake.habbo.avatar
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar.alias.AssetAliasCollection;
   import flash.display.BitmapData;
   
   public class PlaceholderAvatarImage extends AvatarImage
   {
      
      internal static var _fullImageCache:_SafeCls_481 = new _SafeCls_481();
      
      public function PlaceholderAvatarImage(param1:AvatarStructure, param2:AssetAliasCollection, param3:AvatarFigureContainer, param4:String, param5:EffectAssetDownloadManager)
      {
         super(param1,param2,param3,param4,param5,null);
      }
      
      override public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            if(_cache)
            {
               _cache.dispose();
               _cache = null;
            }
            _SafeStr_4605 = null;
            _assets = null;
            _SafeStr_4710 = null;
            _SafeStr_5551 = null;
            _SafeStr_5213 = null;
            _SafeStr_4868 = null;
            if(!_SafeStr_5749 && _SafeStr_4582)
            {
               _SafeStr_4582.dispose();
            }
            _SafeStr_4582 = null;
            _SafeStr_5318 = null;
            _SafeStr_5769 = true;
         }
      }
      
      override protected function getFullImage(param1:String) : BitmapData
      {
         return _fullImageCache[param1];
      }
      
      override protected function cacheFullImage(param1:String, param2:BitmapData) : void
      {
         if(_fullImageCache.getValue(param1))
         {
            (_fullImageCache.getValue(param1) as BitmapData).dispose();
            _fullImageCache.remove(param1);
         }
         _fullImageCache[param1] = param2;
      }
      
      override public function appendAction(param1:String, ... rest) : Boolean
      {
         var _loc3_:String = null;
         if(rest != null && rest.length > 0)
         {
            _loc3_ = rest[0];
         }
         switch(param1)
         {
            case "posture":
               switch(_loc3_)
               {
                  case "lay":
                  case "mv":
                  case "std":
                  case "swim":
                  case "float":
                  case "sit":
                     super.appendAction.apply(null,[param1].concat(rest));
               }
               break;
            case "fx":
            case "dance":
            case "wave":
            case "sign":
            case "cri":
            case "usei":
            case "blow":
            case "67":
               super.addActionData.apply(null,[param1].concat(rest));
         }
         return true;
      }
      
      override public function isPlaceholder() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4605 = "_-7h"
 * @identifier _SafeStr_4710 = "_-TT"
 * @identifier _SafeStr_4868 = "_-A2l"
 * @identifier _SafeStr_5213 = "_-71F"
 * @identifier _SafeStr_5318 = "_-Ar"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5749 = "_-R1g"
 * @identifier _SafeStr_5769 = "_-P3"
 */
